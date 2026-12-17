#!/usr/bin/env bash
# Export the case-study runs for a blind review.
#
# For every run clone ($RUNS_DIR/run-N, checked out on a branch ab/run-N) the script
#   1. takes the run's changes against the base it started from (ma-base or ma-setup,
#      whichever gives the smaller diff; both carry the Next.js security fix),
#   2. drops agent artefacts (AGENTS.md, CLAUDE.md, .agents/, .claude/, .codex/, ...),
#   3. applies the remaining changes to a clean ma-base tree, so every export has the
#      same skeleton and no .git (no commits, authors, trailers or branch names),
#   4. adds a neutral reference pack in review/ (spec, conventions, reuse catalogue,
#      checklist, patch, list of changed files),
#   5. stores it in $REVIEW_OUT/<random id>/ with uniform file times,
#   6. greps the pack and the added lines for words that could reveal agent or setup.
#
# The mapping id -> run goes to review/key.tsv in this repository only, possible
# leaks to review/leaks.txt. Neither is copied into the export.
#
# Usage: review/export-runs.sh [-f] [run-N ...]
#   run-N  runs to export (default: every clone on an ab/run-* branch)
#   -f     replace an existing export (new ids; refused while review/results/ has files)
#
# Environment: RUNS_DIR (~/ab-runs), CTO_REPO (~/Projects/cto/cryptool.org),
#              REVIEW_OUT (~/review-export)

set -euo pipefail

here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
thesis=$(dirname "$here")
runs_dir=${RUNS_DIR:-$HOME/ab-runs}
cto=${CTO_REPO:-$HOME/Projects/cto/cryptool.org}
out=${REVIEW_OUT:-$HOME/review-export}
cache=${XDG_CACHE_HOME:-$HOME/.cache}/cto-review/repo.git
key=$here/key.tsv
leaks=$here/leaks.txt

# Paths that belong to an agent setup, not to the contribution.
artefact_re='(^|/)(AGENTS|CLAUDE|GEMINI)\.md$|^\.(agents|claude|codex|opencode|cursor|gemini|playwright-mcp)/|^opencode\.jsonc?$|^\.mcp\.json$|^skills-lock\.json$|^\.github/copilot'
# Words that could reveal the agent, the model or the configuration.
leak_re='claude|codex|opencode|anthropic|openai|chatgpt|gpt-?[0-9o]|sonnet|\bopus\b|haiku|gemini|qwen|deepseek|kimi|copilot|big ?pickle|\bllm\b|\bmcp\b|\bskills?\b|playwright|co-authored-by|generated (by|with)|ai[- ]generated|agents\.md|\.agents/|ma-setup|ma-base|ab/run|session[ -_]?log'

die() { echo "error: $*" >&2; exit 1; }
usage() { sed -n '2,/^$/p' "$0" | sed 's/^# \{0,1\}//'; exit 2; }
g() { git -C "$cache" "$@"; }

force=0
while getopts fh opt; do
  case $opt in f) force=1 ;; *) usage ;; esac
done
shift $((OPTIND - 1))

# --- earlier export -------------------------------------------------------------
if [ -e "$out" ] && [ -n "$(ls -A "$out")" ]; then
  [ "$force" = 1 ] || die "$out is not empty; pass -f to replace the export (gives new ids)"
  [ -f "$out/.review-export" ] || die "$out has no .review-export marker; not deleting it"
  if [ -d "$here/results" ] && [ -n "$(ls -A "$here/results")" ]; then
    die "review/results/ belongs to the current ids; move it away before re-exporting"
  fi
  rm -rf "$out"
  rm -f "$key" "$leaks"
fi
mkdir -p "$out"
touch "$out/.review-export"

# --- object cache (keeps the user's clones untouched) ---------------------------
mkdir -p "$(dirname "$cache")"
[ -d "$cache" ] || git init -q --bare "$cache"
git -C "$cto" fetch -q origin ma-base ma-setup
g fetch -q --no-tags "$cto" \
  +refs/remotes/origin/ma-base:refs/heads/ma-base \
  +refs/remotes/origin/ma-setup:refs/heads/ma-setup
mtime=$(g log -1 --format=%ct ma-base)

# --- runs to export --------------------------------------------------------------
runs=()
if [ $# -gt 0 ]; then
  for r in "$@"; do runs+=("run-${r#run-}"); done
else
  for d in "$runs_dir"/run-*/; do
    d=${d%/}
    [ -d "$d/.git" ] || continue
    br=$(git -C "$d" branch --show-current)
    if [[ $br == ab/run-* ]]; then runs+=("$(basename "$d")"); else echo "skip $(basename "$d") (on '$br')"; fi
  done
fi
[ ${#runs[@]} -gt 0 ] || die "no runs found in $runs_dir"

[ -f "$key" ] || printf 'id\trun\tbranch\thead\tbase\tslug\tdropped\tuntracked\tleaks\n' > "$key"
: > "$leaks.tmp"

lines_changed() { # base ref -> number of added + deleted lines
  g diff --numstat "$1" "$2" | awk '{ a += ($1 == "-" ? 0 : $1) + ($2 == "-" ? 0 : $2) } END { print a + 0 }'
}

for run in "${runs[@]}"; do
  clone=$runs_dir/$run
  [ -d "$clone/.git" ] || die "$clone is not a git clone"
  br=$(git -C "$clone" branch --show-current)
  [[ $br == ab/run-* ]] || die "$run is on '$br', not on an ab/run-* branch"
  [ -z "$(git -C "$clone" status --porcelain --untracked-files=no)" ] ||
    die "$run has uncommitted changes; commit or stash them first"
  untracked=$(git -C "$clone" status --porcelain | grep -c '^??' || true)

  ref=refs/runs/$run
  g fetch -q --no-tags "$clone" "+HEAD:$ref"
  head=$(g rev-parse --short "$ref")

  base=ma-base
  [ "$(lines_changed ma-setup "$ref")" -lt "$(lines_changed ma-base "$ref")" ] && base=ma-setup

  # Build the review tree: ma-base plus the run's changes, without artefacts.
  tmp=$(mktemp -d)
  export GIT_INDEX_FILE=$tmp/index
  g read-tree ma-base
  dropped=()
  while IFS=$'\t' read -r st path; do
    if [[ $path =~ $artefact_re ]]; then dropped+=("$path"); continue; fi
    case $st in
      D) g update-index --force-remove -- "$path" ;;
      A | M | T)
        read -r mode _ blob _ < <(g ls-tree "$ref" -- "$path")
        if [ "$path" = .gitignore ]; then
          # Keep the lines the run added, except those for agent tools (e.g. .playwright-mcp/),
          # and add them to ma-base's version.
          g diff "$base" "$ref" -- .gitignore | awk '/^\+\+\+ /{next} /^\+/{print substr($0, 2)}' > "$tmp/added"
          while IFS= read -r line; do dropped+=(".gitignore:$line"); done < <(grep -iE "$leak_re" "$tmp/added" || true)
          grep -viE "$leak_re" "$tmp/added" > "$tmp/kept" || true
          if ! grep -q '[^[:space:]]' "$tmp/kept"; then continue; fi
          { g show "ma-base:.gitignore"; cat "$tmp/kept"; } > "$tmp/gitignore"
          g update-index --add --cacheinfo "$mode,$(g hash-object -w "$tmp/gitignore"),$path"
          continue
        fi
        on_base=$(g rev-parse -q --verify "ma-base:$path" || true)
        on_setup=$(g rev-parse -q --verify "ma-setup:$path" || true)
        if [ "$base" = ma-setup ] && [ "$on_base" != "$on_setup" ]; then
          # The file differs between the bases: carry only the run's change over to
          # ma-base, so the setup's own lines don't end up in the export.
          [ -n "$on_base" ] && [ -n "$on_setup" ] ||
            die "$run changed $path, which exists on only one base; export it by hand"
          g show "ma-base:$path" > "$tmp/ours"
          g show "ma-setup:$path" > "$tmp/base"
          g show "$ref:$path" > "$tmp/theirs"
          git merge-file -q "$tmp/ours" "$tmp/base" "$tmp/theirs" ||
            die "$run: the change to $path does not apply to ma-base; export it by hand"
          blob=$(g hash-object -w "$tmp/ours")
        fi
        g update-index --add --cacheinfo "$mode,$blob,$path"
        ;;
      *) die "$run: unexpected status $st for $path" ;;
    esac
  done < <(g diff --name-status --no-renames "$base" "$ref")
  tree=$(g write-tree)
  unset GIT_INDEX_FILE
  rm -rf "$tmp"

  slugs=$(g diff --name-only --diff-filter=A ma-base "$tree" -- ctoapps/ | cut -d/ -f2 | sort -u)
  [ "$(printf '%s\n' "$slugs" | grep -c .)" = 1 ] || die "$run: expected one new app in ctoapps/, found: ${slugs:-none}"
  slug=$slugs
  [ -f "$here/checklists/$slug.md" ] || die "no checklist for '$slug' in review/checklists/"

  # Random id, unique within the export.
  while :; do
    id=$(od -An -N3 -tx1 /dev/urandom | tr -d ' \n')
    [ -e "$out/$id" ] || break
  done
  dest=$out/$id
  mkdir -p "$dest/repo" "$dest/review"

  # Repository after the contribution. Large media is left out, app icons stay.
  g archive "$tree" -- . ':(exclude)public/media' | tar -x -C "$dest/repo"
  g archive "$tree" -- public/media/ctoappicons | tar -x -C "$dest/repo"

  # Reference pack.
  awk -v s="(slug $slug)" '
    /\\begin\{lstlisting\}/ { inb = 1; buf = ""; next }
    /\\end\{lstlisting\}/   { if (index(buf, s)) { printf "%s", buf; found = 1 } inb = 0; next }
    inb && !/^Before planning, ask me/ { line = $0; gsub(/§[^§]*§/, "", line); buf = buf line "\n" }
    END { exit !found }' "$thesis/appendix.tex" > "$dest/review/spec.md" ||
    die "no initial prompt with '(slug $slug)' in appendix.tex"
  cp "$here/conventions.md" "$dest/review/conventions.md"
  cp "$here/checklists/$slug.md" "$dest/review/checklist.md"
  g show ma-setup:.agents/skills/new-cto-app/references/reuse-catalogue.md > "$dest/review/reuse-catalogue.md"
  g diff --no-color --no-renames --no-ext-diff ma-base "$tree" | sed '/^index [0-9a-f]*\.\.[0-9a-f]*/d' > "$dest/review/contribution.patch"
  g diff --no-renames --name-status ma-base "$tree" > "$dest/review/changed-files.txt"

  # Uniform file times, so nothing hints at the export order.
  find "$dest" -exec touch -h -d "@$mtime" {} +

  # Leak check: the reference pack and every added line of the contribution.
  hits=$(
    {
      grep -rniE "$leak_re" "$dest/review" --exclude=contribution.patch | sed "s|^$dest/||"
      awk '/^\+\+\+ b\// { f = substr($0, 7); next } /^\+/ { print "repo/" f ": " substr($0, 2) }' \
        "$dest/review/contribution.patch" | grep -iE "$leak_re"
    } || true
  )
  n=0
  if [ -n "$hits" ]; then
    n=$(printf '%s\n' "$hits" | wc -l)
    printf '%s\n' "$hits" | sed "s|^|$id\t|" >> "$leaks.tmp"
  fi

  dropped_list=$(IFS=,; echo "${dropped[*]:-}")
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$id" "$run" "$br" "$head" "$base" "$slug" \
    "$dropped_list" "$untracked" "$n" >> "$key"
  printf '%-7s -> %s  base %-8s  %3s changed files  dropped: %-30s untracked: %s  leak hits: %s\n' \
    "$run" "$id" "$base" "$(wc -l < "$dest/review/changed-files.txt")" "${dropped_list:-none}" "$untracked" "$n"
done

touch -d "@$mtime" "$out" "$out/.review-export"
cat "$leaks.tmp" >> "$leaks"
rm -f "$leaks.tmp"
echo "exports in $out, key in ${key#"$thesis"/}"
if [ -s "$leaks" ]; then
  echo "possible leaks: $(wc -l < "$leaks") lines in ${leaks#"$thesis"/}; check them before reviewing" >&2
  exit 3
fi
