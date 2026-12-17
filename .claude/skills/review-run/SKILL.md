---
name: review-run
description: Blind AI review of the case-study runs of the CTO (CrypTool-Online) repository. Exports the runs without agent and setup traces (review/export-runs.sh), has each export reviewed in an isolated headless Claude Code session (review/run-reviews.sh), then unblinds the results and lays them out for the review block of the run sheets in case-studies.ods. Use when the user asks to review, rate or "answer the questions" for run branches such as ab/run-2, to fill in the review block, or to run the blinding check.
argument-hint: "[run-N ...] [-n reps] [-m model] [-g]"
allowed-tools: Read, Grep, Glob, Bash(review/export-runs.sh), Bash(review/export-runs.sh *), Bash(review/run-reviews.sh), Bash(review/run-reviews.sh *), Bash(column *), Bash(jq *), Bash(cat review/*), Bash(ls *)
---

# Blind review of the case-study runs

This session **orchestrates** the review; it does not review. It knows which agent and configuration
produced each run (from the thesis repository), so it must not judge code itself: the scores come only
from the isolated reviewer sessions that `review/run-reviews.sh` starts. Never edit `case-studies.ods`,
the files in `review/results/` or anything in the exports or the CTO repository.

How the blinding works (see the header comments of both scripts for details):

- `review/export-runs.sh` builds one export per run in `~/review-export/<random id>/`: a clean ma-base
  tree without `.git` plus the run's changes, with agent artefacts (AGENTS.md, CLAUDE.md, `.agents/`,
  `.claude/`, `.codex/`, `opencode.json`, agent lines in `.gitignore`, ...) dropped, and a neutral
  reference pack in `review/` (spec from `appendix.tex`, `review/conventions.md`, the reuse catalogue,
  `review/checklists/<slug>.md`, the patch). The mapping id → run is written only to `review/key.tsv`,
  possible leaks to `review/leaks.txt`.
- `review/run-reviews.sh` reviews each export in a fresh `claude -p` session started inside the export,
  with only Read/Grep/Glob, no settings, MCP servers or skills, and reads into the thesis repo, the run
  clones and `~/.claude` denied. The prompt (`review/prompt.md`) never mentions agents or configurations.

## 1. Export

If `review/key.tsv` is missing, or the user names runs that are not in it, run `review/export-runs.sh`
(it exports every clone in `~/ab-runs/` that is on an `ab/run-*` branch). Re-exporting an existing export
needs `-f`, gives new ids and is refused while `review/results/` holds files: ask the user before moving
results away.

Then report, in a few lines: run → id, base, dropped files, untracked files in the clone.

- **Leak hits** (exit code 3, `review/leaks.txt`): show them to the user and ask how to handle each one.
  A hit in the contribution is usually fixed by editing that line in the export copy
  (`~/review-export/<id>/repo/...` and the matching line of `review/contribution.patch`) to neutral text;
  the user decides. Don't review an id with unresolved hits.
- **Dropped files** other than agent artefacts, and **untracked files**: mention them, since the reviewer
  cannot see them (e.g. an agent that edited `.gitignore` for its own tools loses that scope finding).

## 2. Review

Run `review/run-reviews.sh` with the user's options; recommend `-n 3` (three independent reviews per run,
to show how stable the scores are) and the default model unless the user names one. A full review takes
several minutes per session, so run it in the background and wait for it to finish. It skips results
that already exist, so after a failure simply start it again.

The reviewer is a Claude model, and Claude Code is one of the agents under review. Mention this
self-preference risk once when presenting results; it belongs in the thesis' limitations.

## 3. Unblind and present

Join `review/key.tsv` with `review/results/<id>/review-*.md`. To name the run sheet, read the run's
neutral branch name in the header of each sheet in `case-studies.ods` (read only), or ask the user.

For each run, give one pair of tables in the sheet's item order, ready to copy row by row:

- Checklist: the majority Y/N, with the agreement in brackets when the reviews disagree (`Y (2/3)`).
  Items the reviewer doesn't judge (`–`, e.g. Builds) stay `–`: the user fills them in from the run log.
- Criteria: the median score, with the range in brackets when the reviews differ (`4 (3–4)`).
- Comment: merge the reviewers' comments into one short cell; keep points raised by at least two reviews,
  mark single-review points with "(1/3)".

Below each pair, list the evidence lines the reviewers gave for every N and every score below 5, so the
user can verify them. Don't add your own judgement of the code; if the user asks whether a finding is
right, check that specific line and say clearly that this check is not blind.

## 4. Blinding check (on request, or with `-g`)

`review/run-reviews.sh -g` runs one extra isolated session per export with `review/guess-prompt.md`,
which asks for a guess of agent and configuration (results in `review/results/<id>/guess.md`). Run it
only after the reviews, so the reviewers themselves never see the candidates. Report a table run → true
agent/config → guess (confidence), and the hit rates for agent (chance 1/3) and configuration (chance
1/2), plus the clues the guesser gave. High hit rates mean the code itself gives the agent away; that
goes into the thesis' limitations.
