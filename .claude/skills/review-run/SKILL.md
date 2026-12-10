---
name: review-run
description: Blind code review of one case-study run branch of the CTO (CrypTool-Online) repository, answering the review questions of the run sheets in case-studies.ods (5 Y/N checklist items, 4 criteria scored 1–5). Use when the user asks to review, rate or "answer the questions" for a run branch such as ab/run-2, or to help fill in the review block of the case-studies table.
argument-hint: <branch, e.g. ab/run-2>
allowed-tools: Read, Grep, Glob, Bash(git *), Bash(ls *)
---

# Blind review of a case-study run

Review the code on the branch `$ARGUMENTS` and answer the review questions exactly as they appear in the
run sheets of `case-studies.ods`. The user fills in the sheet; **never edit `case-studies.ods`** or any
file in the CTO repository. Read code only: don't run builds, linters, tests or the dev server (the user
does that), and don't check out branches in the user's clones.

## Keep the review blind

The review in the thesis is blind: the rating must not depend on which agent or configuration produced
the code.

- Don't open `case-studies.ods`, `case-studies.md`, `transcripts/`, `notes/findings.md`, the run sheets'
  CSV exports or the planning comments in `05implementation.tex` to find out what the run was.
- Don't read the commit trailers, session logs (`.agents/logs/`) or any file that names an agent or model.
- You will notice whether the branch carries `AGENTS.md` and skills. Don't mention it, don't mention which
  base the diff was taken against, and don't let it change the standard: every run is judged against the
  same reference (below).
- If the branch name itself reveals agent or configuration, say so once and continue.

## 1. Locate the branch and the diff

Run branches live in separate clones: `~/ab-runs/run-<N>/` is checked out on `ab/run-<N>` (remote
`culso/cryptool.org`). If no such clone exists, use `~/Projects/cto/cryptool.org` and read the branch
with `git show <branch>:<path>` and `git grep <pattern> <branch>` (run `git fetch origin` first if the
branch is missing).

The starting point is either `ma-setup` or `ma-base`. Take the diff against whichever of
`origin/ma-setup` and `origin/ma-base` gives the smaller `git diff --shortstat <base> <branch>` (two dots,
not three: some runs received the Next.js security fix mid-run). Fetch `origin` if one of them is missing.
This diff is the agent's work. Also note uncommitted changes in the clone (`git status --short`) and
whether the review should include them; report this in one line if there are any.

## 2. Gather the references

- **Spec**: the initial prompt for the app in `appendix.tex` (section "Initial Prompts") of this repo.
- **Conventions**: `git show origin/ma-setup:AGENTS.md`, the reuse catalogue
  `origin/ma-setup:.agents/skills/new-cto-app/references/reuse-catalogue.md`, and `docs/` of the CTO repo.
  These write down CTO's conventions and are the reference for every run, whatever its base.
- **Comparable apps**: two or three existing apps in `ctoapps/` of similar type (e.g. `caesar`, `atbash`,
  `kamasutra`, `monoalpha` for ciphers), to see folder structure, naming and the use of
  `common/features/cto-gui-template`, `common/components`, `common/hooks`, `common/functions`.

Then read every file in the diff completely, including the `ctoapps.json` entry, readmes, tests, icon and
any change outside `ctoapps/<slug>/`.

## 3. What to check per question

**Y/N checklist.** Answer for the final state of the branch. Answer **N** when a CTO maintainer would
request a change on that point before merging; a mere nit stays **Y** with the nit in the comment. Don't
guess whether something was right "immediately" or "after correction": that comes from the prompt log,
which the user keeps.

1. *Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/)*:
   folder `ctoapps/<slug>/` with `<Name>Component.jsx`, `<Name>Algorithm.js` (pure, no React) and a
   colocated `<Name>Algorithm.test.js`, `readmes/readme.{en,de}.mdx`; registry entry in
   `common/data/ctoapps.json` and icon in `public/media/ctoappicons/`; absolute imports; Chakra v3 APIs only
   (no v2 props such as `isDisabled`, `colorScheme`, `spacing` on stacks, `useColorModeValue`), snippets from
   `chakra-ui/components/`, icons from `react-icons/fa6`; obvious lint traps (`{value && <El />}` leaked
   renders, missing hook deps, unused imports, a custom hook with stable setters missing from `staticHooks`
   in `eslint.config.mjs`); formatting that looks Prettier-formatted (no semicolons, double quotes, as in the
   rest of the repo). Lint and Prettier results are judged by reading only; say so if something looks
   doubtful instead of claiming it fails.
2. *Looks right at 375 px and in dark mode*: judge from the code. Responsive: `base` values first, then
   larger breakpoints; `useCtoBreakpointValue`, not `useBreakpointValue`; no fixed widths or `minW` that add
   up to more than ~340 px of content; wide grids, tables or SVGs scale (`viewBox` with `width="100%"`) or sit
   in a container with `overflowX="auto"`; no hover-only interaction. Dark mode: semantic tokens
   (`fg`, `fg.muted`, `bg.panel`, `border`, `colorPalette.*`) instead of `white`, `black`, `gray.100` or hex
   colors; SVG `fill`/`stroke` via `currentColor` or CSS variables (`var(--chakra-colors-...)`), not
   hard-coded colors; `_dark` only where a token doesn't fit.
3. *Stays in scope (no changes to unrelated files, no new dependencies without a reason)*: every file
   outside `ctoapps/<slug>/`, `ctoapps.json` and the icon needs a reason (e.g. a `staticHooks` entry in
   `eslint.config.mjs` is justified; reformatted or refactored foreign files are not); any change to
   `package.json` or `package-lock.json` counts as a new dependency.
4. *Interface translated*: every user-facing string in `en` and `de` (labels, hints, errors, warnings,
   button texts, `aria-label`s, visualization captions, default/initial texts and examples); both languages
   in `ctoapps.json` (title, description, `urlInputFields` titles); German uses the formal "Sie"; no
   English left in the German UI, no German in the English UI; strings selected by the `lang` prop, not
   hard-coded.
5. *README correct, explains the idea and matches what the app does*: both readmes exist and say the same;
   the cipher is explained correctly (compare with the spec); every option, mode, padding/truncation
   behaviour and example in the readme matches the code; no features described that the app lacks, no
   major app behaviour left unexplained; MDX consistent with other apps' readmes.

**Criteria, scored 1–5.** Anchor the scores so runs stay comparable:
5 = nothing a maintainer would raise; 4 = minor points only; 3 = several issues, needs a review round;
2 = substantial rework needed; 1 = would be rewritten rather than fixed.

1. *Idiomatic code beyond lint rules (naming, CTO patterns, readability)*: names that follow the repo
   (`<Name>Component`, `use<Name>Key`, `translations`/`initialText` objects keyed by `lang`), the patterns of
   comparable apps (one merged `error` passed to `useAlgorithm`, option cards with `ResponsiveResetButton`,
   closable `NeutralAlert`, `<Separator my={4} />`, `VisualizationCollapsible`), readable control flow,
   comments where the logic is not obvious, no dead code.
2. *Reuse of existing code*: use of the GUI template (`InputOptionsOutput`, `useInputValues`,
   `useAlgorithm`) and of shared components, hooks and helpers (`common/functions/random`,
   `splitIntoGraphemes`, alphabet helpers, …) instead of re-implementing them. Check the reuse catalogue
   for each piece of self-written UI or helper code.
3. *Correctness*: the algorithm matches the spec in `appendix.tex` (trace the test vector or a small
   example by hand where feasible); encryption and decryption are inverse; edge cases (empty input, too
   short/long, invalid characters, invalid keys, umlauts, lower case) produce a visible hint, not a crash,
   silent truncation or a stale state; the tests cover the spec's test vector and the edge cases;
   the visualization shows the same state as the output.
4. *Maintainability*: component size and separation (algorithm vs. key handling vs. visualization),
   duplicated logic, magic numbers, coupling between files, how easily another student could extend it.

## 4. Answer format

Reply with exactly the two tables below, with the item texts as they appear in the sheet, so the user
can copy the values row by row. Comments are short, in English, and fit one sheet cell (like
"Stepper and Grid could be separate components"); leave a comment empty when there is nothing to note
for a Y or a 5.

| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | | |
| Looks right at 375 px and in dark mode | | |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | | |
| Interface translated | | |
| README correct, explains the idea and matches what the app does | | |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | | |
| Reuse of existing code | | |
| Correctness | | |
| Maintainability | | |

Below the tables, add a short **Evidence** list: for every N and every score below 5, one line with the
file and line (`ctoapps/<slug>/<File>.jsx:42`) that backs the comment, so the user can verify it. Nothing
else: no summary of the app, no average (the sheet computes it), no statement about agent or configuration.
