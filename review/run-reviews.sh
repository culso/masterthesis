#!/usr/bin/env bash
# Review the exports of review/export-runs.sh, each in its own isolated headless Claude Code session.
#
# Each session starts in $REVIEW_OUT/<id>/ with only the Read, Grep and Glob tools, no user or project
# settings, no MCP servers, no skills, no session persistence, and with reads into the thesis repository,
# the run clones, the CTO clone, the export cache and ~/.claude denied. It gets review/prompt.md as its
# prompt and never sees review/key.tsv. Exports are reviewed in random order; finished results are kept,
# so an interrupted batch can simply be started again.
#
# Usage: review/run-reviews.sh [-n reps] [-m model] [-g] [id ...]
#   -n reps   reviews per export (default 1)
#   -m model  model for the reviewer (default: Claude Code's default model)
#   -g        also run the blinding check (review/guess-prompt.md, one session per export)
#   id        exports to review (default: all ids in review/key.tsv)
#
# Results: review/results/<id>/review-<k>.md (answer) and review-<k>.json (cost, model, session);
#          review/results/<id>/guess.md and guess.json for the blinding check.

set -euo pipefail

here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
thesis=$(dirname "$here")
runs_dir=${RUNS_DIR:-$HOME/ab-runs}
cto=${CTO_REPO:-$HOME/Projects/cto/cryptool.org}
out=${REVIEW_OUT:-$HOME/review-export}
cache=${XDG_CACHE_HOME:-$HOME/.cache}/cto-review
key=$here/key.tsv
results=$here/results

die() { echo "error: $*" >&2; exit 1; }
usage() { sed -n '2,/^$/p' "$0" | sed 's/^# \{0,1\}//'; exit 2; }

reps=1 model= guess=0
while getopts n:m:gh opt; do
  case $opt in
    n) reps=$OPTARG ;;
    m) model=$OPTARG ;;
    g) guess=1 ;;
    *) usage ;;
  esac
done
shift $((OPTIND - 1))
[[ $reps =~ ^[1-9][0-9]*$ ]] || die "-n needs a positive number"
[ -f "$key" ] || die "no review/key.tsv; run review/export-runs.sh first"

if [ $# -gt 0 ]; then ids=("$@"); else mapfile -t ids < <(tail -n +2 "$key" | cut -f1); fi
mapfile -t ids < <(printf '%s\n' "${ids[@]}" | shuf)

# Permission rule for a path: ~/... under the home directory, //... otherwise.
rule() { case $1 in "$HOME"/*) echo "Read(~${1#"$HOME"}/**)" ;; *) echo "Read(/$1/**)" ;; esac; }
settings=$(jq -cn --arg a "$(rule "$thesis")" --arg b "$(rule "$runs_dir")" --arg c "$(rule "$cto")" \
  --arg d "$(rule "$cache")" --arg e "$(rule "$HOME/.claude")" \
  '{permissions: {deny: [$a, $b, $c, $d, $e]}}')

judge() { # dir prompt-file result-base
  local dir=$1 prompt=$2 res=$3
  (
    cd "$dir"
    claude -p --setting-sources project --strict-mcp-config --disable-slash-commands \
      --tools Read,Grep,Glob --no-session-persistence --output-format json \
      --settings "$settings" ${model:+--model "$model"} "$(cat "$prompt")"
  ) > "$res.json.tmp" || { echo "  failed, see $res.json.tmp" >&2; return 1; }
  if [ "$(jq -r .is_error "$res.json.tmp")" = true ] || [ -z "$(jq -r '.result // empty' "$res.json.tmp")" ]; then
    echo "  no answer, see $res.json.tmp" >&2
    return 1
  fi
  mv "$res.json.tmp" "$res.json"
  jq -r .result "$res.json" > "$res.md"
  printf '  done (%s USD)\n' "$(jq -r '.total_cost_usd // "?"' "$res.json")"
}

failed=0
for id in "${ids[@]}"; do
  dir=$out/$id
  [ -d "$dir/repo" ] && [ -d "$dir/review" ] || die "no export $dir"
  mkdir -p "$results/$id"
  for k in $(seq 1 "$reps"); do
    res=$results/$id/review-$k
    [ -f "$res.md" ] && continue
    echo "review $id #$k"
    judge "$dir" "$here/prompt.md" "$res" || failed=$((failed + 1))
  done
  if [ "$guess" = 1 ] && [ ! -f "$results/$id/guess.md" ]; then
    echo "guess $id"
    judge "$dir" "$here/guess-prompt.md" "$results/$id/guess" || failed=$((failed + 1))
  fi
done

[ "$failed" = 0 ] || die "$failed sessions failed; start the script again to retry them"
echo "results in ${results#"$thesis"/}"
