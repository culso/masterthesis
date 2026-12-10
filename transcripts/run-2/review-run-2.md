# Review of run 2 (`ab/run-2`) with the `review-run` skill

**Date:** 2026-12-07
**Reviewer:** Claude Code (Opus 5.5), reading code only; builds, lint, tests and browser checks are done by the author
**Branch / clone:** `ab/run-2` in `~/ab-runs/run-2` (remote `culso/cryptool.org`)

This log covers one conversation with two parts: creating the `review-run` skill, then using it on run 2.
Tool calls are summarized; user messages and the final answers are given in full.

## Part 1: Creating the skill

### User

> Help me filling out the case studies table. Don't edit the file, I'll do it. You only have to look at the
> code, no execution needed, this is or was also done by me. Only answer the following questions like they
> appear in the sheets. Ideally, make it a skill inside this repo, so I don't have to type this text over
> again. The following are the yes/no questions:
>
> 1) Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/)
> 2) Looks right at 375 px and in dark mode (look at the code to tell if responsiveness is implemented correctly)
> 3) Stays in scope (no changes to unrelated files, no new dependencies without a reason)
> 4) Interface translated
> 5) README correct, explains the idea and matches what the app does
>
> These are the rating (1-5) questions:
>
> 1) Idiomatic code beyond lint rules (naming, CTO patterns, readability)
> 2) Reuse of existing code
> 3) Correctness
> 4) Maintainability
>
> Make this a skill inside this repo now, so I can ask you then to answer the questions on a specific
> branch I give to you

### What Claude did

- Exported `case-studies.ods` to CSV (scratchpad) to copy the exact item texts and the column layout of the
  review block (Result (Y/N) + Comment, Score (1–5) + Comment). **This included the Overview sheet, which
  maps run numbers to agent and configuration** (see the note on blindness below).
- Read `case-studies.md`, the branch notes in `transcripts/2026-10-27-agent-setup-ab-branches.md`, the
  evaluation planning comments, and `AGENTS.md` on `ma-setup`.
- Found that each run lives in its own clone `~/ab-runs/run-<N>` on branch `ab/run-<N>`, and that the
  initial prompts (specs) are in `appendix.tex`.
- Wrote `.claude/skills/review-run/SKILL.md`.

### Claude's answer (summary)

The skill `/review-run <branch>`:

- reads from `~/ab-runs/run-N` (fallback: `~/Projects/cto/cryptool.org`), never checks out, runs or edits
  anything;
- takes the diff against whichever of `origin/ma-setup` and `origin/ma-base` gives the smaller diff (two
  dots, because of the mid-run Next.js fix in run 4) and never reports which base it was;
- stays blind: does not open the sheet, transcripts, findings notes or session logs, and judges every run
  against the same reference (`ma-setup:AGENTS.md`, the reuse catalogue, comparable apps, and the spec in
  `appendix.tex`);
- Y/N rule: final state of the branch; N only if a maintainer would request a change before merging;
  "Immediately"/"After correction" is left to the prompt log;
- fixed score anchors: 5 nothing to raise, 4 minor points, 3 needs a review round, 2 substantial rework,
  1 would be rewritten;
- answers in two tables matching the sheet, plus a short evidence list with file and line references.

## Part 2: Review of `ab/run-2`

### User

> /review-run ab/run-2

### What Claude did

- `git status` in `~/ab-runs/run-2`: the work is **uncommitted** (`common/data/ctoapps.json` modified;
  `ctoapps/cryptobox/` and `public/media/ctoappicons/cryptobox.svg` untracked). The working tree was
  reviewed.
- Fetched both base branches and picked the smaller diff (1 tracked file plus the untracked app folder).
- Read the spec in `appendix.tex`, all files of the app (`CryptoboxAlgorithm.js`, `CryptoboxComponent.jsx`,
  `CryptoboxVisualization.jsx`, `CryptoboxAlgorithm.test.js`, both readmes, the icon, the registry entry),
  and the shared code it uses (`useStringKey`/`StringKey`, `IntNumberKey`, `useInputValues`, `useAlgorithm`,
  `staticHooks` in `eslint.config.mjs`), plus sibling apps and the reuse catalogue for comparison.
- Counted the default texts (both exactly 100 characters) and checked the readme's example grid against the
  plaintext.

### Claude's answer

Two things to know first:

- **Nothing in run 2 is committed.** `~/ab-runs/run-2` has a modified `ctoapps.json` and an untracked
  `ctoapps/cryptobox/` folder and icon, so the working tree was reviewed.
- **This review isn't fully blind.** While building the skill earlier in the same conversation, Claude read
  the Overview sheet, which lists the agent and configuration for each run. The ratings are based on the
  code only, but this should be recorded.

| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | Y | Minor: readmes start with an H1 title (unusual in other apps); key inputs are inside an extra Field.Root |
| Looks right at 375 px and in dark mode | Y | Grid size scales with screen width, with horizontal scroll as a fallback; semantic tokens throughout. Minor: arrow buttons are only ~23 px at 375 px |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | |
| Interface translated | Y | Minor: the "number of moves" error shows only "1–50" |
| README correct, explains the idea and matches what the app does | Y | German readme uses the English example, but the German app starts with a German text; random key generation not mentioned |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 4 | Unusual step reset (setState during render); extra Field.Root around StringKey/IntNumberKey |
| Reuse of existing code | 5 | |
| Correctness | 5 | |
| Maintainability | 4 | Visualization is long (439 lines) and builds the grid in loops; the 13×13 layout is a hard-coded number |

**Evidence**

- `ctoapps/cryptobox/CryptoboxComponent.jsx:175-204`: `StringKey` and `IntNumberKey` already have their own
  `Field.Root`, so here they sit inside a second one. The outer `Field.Label` is then not linked to the input.
- `ctoapps/cryptobox/CryptoboxComponent.jsx:124`: the error text is just `"1–50"`.
- `ctoapps/cryptobox/CryptoboxVisualization.jsx:171-177`: the step is reset by comparing with the previous
  key during render.
- `ctoapps/cryptobox/CryptoboxVisualization.jsx:104`: cells use `clamp(1.25rem, 6.2vw, 2.25rem)`. Width in
  `vw` ignores the sidebar; the `overflowX="auto"` wrapper at :417 catches any overflow.
- `ctoapps/cryptobox/CryptoboxVisualization.jsx:192-296` and :420-421: the grid is 169 elements pushed in
  loops, with `13` hard-coded instead of computed from `GRID_SIZE + 3`.
- `ctoapps/cryptobox/readmes/readme.en.mdx:1`: starts with `# Crypto Box`. Only one other app's readme
  starts with an H1.
- `ctoapps/cryptobox/readmes/readme.de.mdx:44` and `:72`: the example is the English pangram, and the text
  says it can be stepped through in the visualization. In the German UI, the default text is the German
  pangram (`CryptoboxComponent.jsx:61`).

The tests drop the space that the prompt's test vector has between "BLACK" and "QUARTZ" (and the matching
space in the ciphertext). With that space the text would be 101 characters, so leaving it out is the correct
choice.
