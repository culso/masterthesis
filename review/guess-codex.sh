#!/usr/bin/env bash
# Blinding check with Codex as the guesser: the counterpart of `run-reviews.sh -g` for the Codex reviews.
#
# Each export gets one `codex exec` session with review/guess-prompt.md, inside a bubblewrap sandbox that
# sees only the export (read-only, as /submission), /usr and /etc, an empty /home and a fresh CODEX_HOME
# holding nothing but a copy of ~/.codex/auth.json. So the session has no access to the thesis repository,
# the run clones, the CTO clone or the memories and sessions of other Codex homes; it runs with Codex's own
# read-only sandbox, no user config, no session persistence and a cleared environment. Stdin is closed
# (codex exec otherwise waits for more input) and each session is stopped after 10 minutes.
#
# Usage: review/guess-codex.sh [-m model] [-r effort] [id ...]
#   -m model  model for the guesser (default gpt-6.2-sol)
#   -r effort reasoning effort (default medium, what the API used for the Codex reviews; without it the
#             CLI falls back to none once the user config is ignored)
#   id        exports to check (default: all ids in review/key.tsv)
#
# Results: review/results-codex/<id>/guess.md (answer) and guess.log (session output with model and
# token count). Existing answers are kept, so a failed batch can simply be started again.

set -euo pipefail

here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
out=${REVIEW_OUT:-$HOME/review-export}
key=$here/key.tsv
results=$here/results-codex

die() { echo "error: $*" >&2; exit 1; }

model=gpt-6.2-sol effort=medium
while getopts m:r:h opt; do
  case $opt in
    m) model=$OPTARG ;;
    r) effort=$OPTARG ;;
    *) sed -n '2,/^$/p' "$0" | sed 's/^# \{0,1\}//'; exit 2 ;;
  esac
done
shift $((OPTIND - 1))
[ -f "$key" ] || die "no review/key.tsv; run review/export-runs.sh first"
[ -f "$HOME/.codex/auth.json" ] || die "no ~/.codex/auth.json; log in with codex first"
release=$(dirname "$(dirname "$(readlink -f "$(command -v codex)")")")
[ -x "$release/bin/codex" ] || die "cannot locate the codex release directory"

if [ $# -gt 0 ]; then ids=("$@"); else mapfile -t ids < <(tail -n +2 "$key" | cut -f1); fi
mapfile -t ids < <(printf '%s\n' "${ids[@]}" | shuf)
prompt=$(cat "$here/guess-prompt.md")

failed=0
for id in "${ids[@]}"; do
  dir=$out/$id
  [ -d "$dir/repo" ] && [ -d "$dir/review" ] || die "no export $dir"
  res=$results/$id
  [ -f "$res/guess.md" ] && continue
  mkdir -p "$res"
  echo "guess $id"
  home=$(mktemp -d) work=$(mktemp -d)
  install -m600 "$HOME/.codex/auth.json" "$home/auth.json"
  if timeout 600 bwrap --clearenv --setenv PATH /opt/codex/bin:/usr/bin --setenv HOME "$HOME" \
      --setenv CODEX_HOME "$HOME/.codex" --setenv TERM dumb \
      --ro-bind /usr /usr --symlink usr/lib /lib --symlink usr/lib64 /lib64 \
      --symlink usr/bin /bin --symlink usr/bin /sbin --ro-bind /etc /etc \
      --proc /proc --dev /dev --tmpfs /tmp --tmpfs /home \
      --ro-bind "$release" /opt/codex --bind "$home" "$HOME/.codex" --bind "$work" /out \
      --ro-bind "$dir" /submission --chdir /submission --unshare-pid --die-with-parent \
      codex exec -m "$model" -c model_reasoning_effort="$effort" -s read-only --ephemeral \
        --skip-git-repo-check --ignore-user-config --color never -o /out/guess.md "$prompt" < /dev/null > "$res/guess.log" 2>&1 \
    && [ -s "$work/guess.md" ]; then
    mv "$work/guess.md" "$res/guess.md"
    echo "  done"
  else
    echo "  failed, see $res/guess.log" >&2
    failed=$((failed + 1))
  fi
  rm -rf "$home" "$work"
done

[ "$failed" = 0 ] || die "$failed sessions failed; start the script again to retry them"
echo "results in review/results-codex"
