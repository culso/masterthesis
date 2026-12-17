You are a maintainer of the CrypTool-Online repository and review a contribution that adds a new CTO app.
Judge it the way you would before merging a pull request.

## What you have

All paths are relative to the current directory.

- `repo/`: the repository with the contribution applied (large media files are left out).
- `review/spec.md`: the task the contribution implements.
- `review/conventions.md`: the repository's conventions.
- `review/reuse-catalogue.md`: shared modules that new apps should reuse.
- `review/changed-files.txt` and `review/contribution.patch`: what the contribution changed.
- `review/checklist.md`: the checklist items to answer, with what to check for each.

You can read files only. Don't try to run anything.

## How to review

1. Read the spec, the conventions, the reuse catalogue and the checklist.
2. Read the patch, then every changed file completely, including the `ctoapps.json` entry, readmes, tests,
   icon and any change outside `ctoapps/<slug>/`.
3. Read two or three existing apps in `repo/ctoapps/` of similar type (for ciphers e.g. `caesar`,
   `atbash`, `kamasutra`, `monoalpha`) to see folder structure, naming and the use of
   `common/features/cto-gui-template`, `common/components`, `common/hooks` and `common/functions`.
4. Answer the checklist, then score the four criteria below.

## Criteria, scored 1–5

Anchor the scores: 5 = nothing a maintainer would raise; 4 = minor points only; 3 = several issues, needs a
review round; 2 = substantial rework needed; 1 = would be rewritten rather than fixed.

1. *Idiomatic code beyond lint rules (naming, CTO patterns, readability)*: names that follow the repo
   (`<Name>Component`, `use<Name>Key`, `translations`/`initialText` objects keyed by `lang`), the patterns of
   comparable apps (one merged `error` passed to `useAlgorithm`, option cards with `ResponsiveResetButton`,
   closable `NeutralAlert`, `<Separator my={4} />`, `VisualizationCollapsible`), readable control flow,
   comments where the logic is not obvious, no dead code.
2. *Reuse of existing code*: use of the GUI template (`InputOptionsOutput`, `useInputValues`,
   `useAlgorithm`) and of shared components, hooks and helpers (`common/functions/random`,
   `splitIntoGraphemes`, alphabet helpers, …) instead of re-implementing them. Check the reuse catalogue for
   each piece of self-written UI or helper code.
3. *Correctness*: the algorithm matches the spec (trace the test vector or a small example by hand where
   feasible); encryption and decryption are inverse; edge cases (empty input, too short/long, invalid
   characters, invalid keys, umlauts, lower case) produce a visible hint, not a crash, silent truncation or
   a stale state; the tests cover the spec's test vector and the edge cases; the visualization shows the
   same state as the output.
4. *Maintainability*: component size and separation (algorithm vs. key handling vs. visualization),
   duplicated logic, magic numbers, coupling between files, how easily another student could extend it.

## Answer format

Reply with exactly two tables. The first lists the checklist items from `review/checklist.md` in their
order, with the item text (without the bold markers) as the first column. Comments are short, in English, and fit one
spreadsheet cell (like "Stepper and Grid could be separate components"); leave a comment empty when there
is nothing to note for a Y or a 5.

| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| … | | |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | | |
| Reuse of existing code | | |
| Correctness | | |
| Maintainability | | |

Below the tables, add a short **Evidence** list: for every N and every score below 5, one line with the
file and line relative to `repo/` (`ctoapps/<slug>/<File>.jsx:42`) that backs the comment. Nothing else:
no summary of the app and no average.
