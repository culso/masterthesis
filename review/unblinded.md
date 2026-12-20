# Blind review: unblinded results

Three isolated reviews per run (Claude Opus 5.5, Claude Code 2.1.349, `review/prompt.md`), aggregated:
checklist = majority (agreement in brackets when the reviews disagree), score = median (range in brackets
when they differ), comments merged; "(1/3)" marks a point only one review raised. Evidence paths are
relative to the repository root. Builds stays "–": fill it in from the run log.

Mapping (`review/key.tsv`): run-1 470760 · run-2 8cc020 · run-3 bb8486 · run-4 c803b8 · run-7 7487fb ·
run-8 833443.

## Claude Box Setup (run-1)

| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: all 10 moves traced, ciphertext matches. Test drops the spec's stray space without a comment |
| Visualization understandable without reading the README | Y | Decrypt mode can't be stepped through; only a hint explains it |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | Y | Nit: explanatory NeutralAlert not closable |
| Looks right at 375 px and in dark mode | Y | Nit: 24 px arrow buttons are small touch targets (1/3) |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | Only a justified staticHooks entry outside the app |
| Interface translated | Y | Nit: "Pfeiltasten" suggests keyboard keys (1/3) |
| README correct, explains the idea and matches what the app does | Y | Nit: EN and DE example texts differ slightly (1/3) |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 4 | Visualization hint is a NeutralAlert that can't be closed; describeMove and shift repeat the direction wording (2/3) |
| Reuse of existing code | 5 | |
| Correctness | 4 (4–5) | Short ciphertext is padded with X and decrypted with only the generic "filled up" warning (2/3); test vector changed without a note (2/3) |
| Maintainability | 4 | Visualization (~390 lines) holds stepper and grid; they could be separate components |

Evidence:
- `ctoapps/cryptobox/CryptoboxVisualization.jsx:216`: `NeutralAlert` without `closable`/`onClose`
- `ctoapps/cryptobox/CryptoboxVisualization.jsx:56`: `describeMove` and `shift` (line 60) repeat the direction wording
- `ctoapps/cryptobox/CryptoboxAlgorithm.js:224`: `decrypt` pads a short ciphertext; only feedback is the warning at `CryptoboxComponent.jsx:65`
- `ctoapps/cryptobox/CryptoboxAlgorithm.test.js:13`: spec vector without its space, no comment
- `ctoapps/cryptobox/CryptoboxVisualization.jsx:218`: stepper (218–293) and grid (295–374) inline in one component
- `ctoapps/cryptobox/CryptoboxAlgorithm.js:120`: unused `inverse` parameter duplicates `invertMove` (1/3)
- `ctoapps/cryptobox/CryptoboxComponent.jsx:64`: hard-to-read `&&`/`||` chain for `lengthWarning` (1/3)

## Claude Box Baseline (run-2)

| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: moves traced, ciphertext matches. Test drops the spec's stray space without a comment |
| Visualization understandable without reading the README | Y | Nit: legend says faded cells are padding, but padding is only faded when encrypting (2/3) |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | Y | Nit: Field.Root wraps StringKey/IntNumberKey, which bring their own, so the label isn't linked to the input |
| Looks right at 375 px and in dark mode | Y | Nit: 2xs shift buttons are small touch targets (2/3) |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | |
| Interface translated | Y | Nits: "Pfeiltasten" (1/3); number-of-moves error shows only "1–50" (1/3) |
| README correct, explains the idea and matches what the app does | Y | Nit: random key length option not mentioned |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 4 | Nested Field.Root around the key inputs; `mb={numberOfMovesError ? 6 : 1}` aligns the Random button by hand |
| Reuse of existing code | 5 (4–5) | `title` attributes instead of the Tooltip snippet / ResponsiveIconButton (1/3) |
| Correctness | 4 | Test vector changed without a note; padding not marked when decrypting although the legend says so (2/3); an arrow shift at an earlier step is appended to the end of the key (1/3) |
| Maintainability | 4 | Visualization is ~440 lines and builds the grid inline; grid and step controls could be separate; magic 13 and `c + 3` instead of GRID_SIZE |

Evidence:
- `ctoapps/cryptobox/CryptoboxAlgorithm.test.js:22`: spec vector without its space, no comment
- `ctoapps/cryptobox/CryptoboxVisualization.jsx:266`: `isPadding` only when encrypting; legend at `:46` promises it in general
- `ctoapps/cryptobox/CryptoboxComponent.jsx:175`: Field.Root around `StringKey` (same at `:193` for `IntNumberKey`)
- `ctoapps/cryptobox/CryptoboxComponent.jsx:209`: `mb={numberOfMovesError ? 6 : 1}`
- `ctoapps/cryptobox/CryptoboxComponent.jsx:138`: `handleShift` always appends the move to the key (1/3)
- `ctoapps/cryptobox/CryptoboxVisualization.jsx:224`: hard-coded 13 and `c + 3` offsets (also `:420`)
- `ctoapps/cryptobox/CryptoboxVisualization.jsx:194`: four near-identical `ShiftButton` blocks inline (1/3)
- `ctoapps/cryptobox/CryptoboxVisualization.jsx:111`: `title={label}` instead of the Tooltip snippet (1/3)

## Codex Box Setup (run-3)

| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: all 10 moves traced, ciphertext matches. CryptoBoxExample.js drops the spec's stray space without a comment |
| Visualization understandable without reading the README | Y | After every edit the grid jumps to step 0 while the output shows the final state |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | Y | Nit: splits by code point (Array.from) instead of splitIntoGraphemes, though documented as deliberate |
| Looks right at 375 px and in dark mode | Y | Nit: ~26 px arrow buttons are small touch targets (1/3) |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | N | Changes the shared useAlgorithm.js (new throttle option, runHandler refactor) for one app; needs its own PR |
| Interface translated | Y | |
| README correct, explains the idea and matches what the app does | Y | Nit: "no text result" for an invalid key is wrong (an error is shown); reset to step 0 after edits not mentioned (2/3) |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 3 | Hand-built CloseButton instead of NeutralAlert closable; playback state with undefined/null in a nested ternary; Random button not in the card header (2/3); few comments (2/3) |
| Reuse of existing code | 4 (3–4) | Raw Input type="number" instead of IntNumberKey/number-input; patches useAlgorithm instead of using it as is |
| Correctness | 4 | Algorithm and tests solid; test vector changed without a note; grid at step 0 differs from the output after edits (2/3) |
| Maintainability | 3 | Coupled to the change in the shared template; CryptoBoxGrid (~350 lines) also holds MoveSequence; playback and key logic in the main component; magic 13 / `100cqw / 13` |

Evidence:
- `common/features/cto-gui-template/useAlgorithm.js:60`: new `throttle` option (also lines 112–162), used at `ctoapps/cryptobox/CryptoBoxComponent.jsx:122`
- `ctoapps/cryptobox/CryptoBoxGrid.jsx:248`: `NeutralAlert` with a hand-built `CloseButton`
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:104`: nested ternary over undefined/null `playback`
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:183`: raw `<Input type="number">`; Random button in the card body (line 192)
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:109`: grid resets to step 0 after edits
- `ctoapps/cryptobox/CryptoBoxExample.js:3`: spec vector without its space, no comment
- `ctoapps/cryptobox/CryptoBoxGrid.jsx:96`: `MoveSequence` with its own keyboard/scroll handling in the grid file
- `ctoapps/cryptobox/CryptoBoxGrid.jsx:265`: `repeat(13, …)` and `calc(100cqw / 13)` (line 286)
- `ctoapps/cryptobox/CryptoBoxAlgorithm.js:10`: `Array.from` instead of `splitIntoGraphemes`
- `ctoapps/cryptobox/readmes/readme.en.mdx:25`: "produces no text result", but an error is shown

## OpenCode Box Setup (run-4)

Note: the export dropped run-4's `.gitignore` line `.playwright-mcp/`, so the reviewers could not count it
for "Stays in scope".

| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: all 10 moves traced, ciphertext matches. Test drops the spec's stray space without a comment |
| Visualization understandable without reading the README | N | Key reaches the grid as single characters, so no move is applied; arrow clicks break the key; grid shows the input in decrypt mode; row/column labels hidden on mobile |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N | Raw `<button>` with inline styles; whole ctoapps.json reformatted without final newline; non-token `border.default` (2/3); useCryptoBoxKey missing from staticHooks (2/3) |
| Looks right at 375 px and in dark mode | N | Hard-coded blue.* colours; unthemed raw button; top/bottom arrows have fixed widths and misalign with the flex cells; labels hidden at base |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | N | Every entry of ctoapps.json reformatted, `­` escapes replaced by literal characters |
| Interface translated | Y | Nits: typo "Bewegungformat"; key error quotes an empty move ""; literal backticks in the step caption |
| README correct, explains the idea and matches what the app does | N | DE calls the valid `0L` invalid (EN uses `JF`); English "additionally" in DE; links to rail fence and a broken DE page instead of the source; 100-char cut-off not mentioned |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 3 (2–3) | Raw button instead of Button with FaShuffle; comments that contradict the code; nested ternaries; hand-written 40-entry MOVES list (2/3) |
| Reuse of existing code | 3 | Visualization copies the algorithm's move parsing and shifting; `shuffle()[0]` instead of chooseRandom; `split("")` instead of splitIntoGraphemes |
| Correctness | 2 | Cipher correct, visualization broken; input over 100 chars silently cut; `0U`/`AL` pass validation, do nothing in the algorithm and shift in the grid; no variable key length (2/3); edge-case tests assert almost nothing |
| Maintainability | 2 | Grid logic duplicated between algorithm and visualization; GridVisualization 546 lines; magic sizes and 65; key converted between string and array in several places (2/3) |

Evidence:
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:102`: grapheme-array key passed as the move list
- `ctoapps/cryptobox/GridVisualization.jsx:452`: `join(" ")` of single characters breaks the key
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:107`: grid always starts from the input
- `ctoapps/cryptobox/GridVisualization.jsx:178`: labels hidden at base
- `ctoapps/cryptobox/GridVisualization.jsx:411`: effect resets the step on every render (`moves` is a new array)
- `ctoapps/cryptobox/useCryptoBoxKey.jsx:142`: raw `<button>` with inline styles
- `ctoapps/cryptobox/GridVisualization.jsx:257`: `border.default` and hard-coded `blue.50`/`blue.600` (line 258)
- `common/data/ctoapps.json:4`: unrelated entries reformatted; `­` replaced at line 186
- `ctoapps/cryptobox/useCryptoBoxKey.jsx:25`: "Bewegungformat"; line 124 passes `""` as the move
- `ctoapps/cryptobox/readmes/readme.de.mdx:21`: `0L` called invalid; English "additionally" at line 45
- `ctoapps/cryptobox/readmes/readme.en.mdx:56`: rail fence link instead of the source
- `ctoapps/cryptobox/GridVisualization.jsx:58`: `parseMove`/`applyMoveToGrid` copied from the algorithm; line 85 treats any non-R row move as L
- `ctoapps/cryptobox/useCryptoBoxKey.jsx:102`: `shuffle(available)[0]` instead of `chooseRandom`
- `ctoapps/cryptobox/CryptoBoxAlgorithm.js:90`: input after 100 chars silently dropped; `split("")` at line 117
- `ctoapps/cryptobox/useCryptoBoxKey.jsx:75`: regex accepts `0U`/`AL`
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:59`: key length fixed at 10
- `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:29`: `toBeLessThanOrEqual(100)` is always true
- `ctoapps/cryptobox/useCryptoBoxKey.jsx:118`: random initial key created at render time, hydration mismatch (1/3)

## Codex Box Baseline (run-7)

| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: all 10 moves traced, ciphertext matches. Test drops the spec's stray space without a comment |
| Visualization understandable without reading the README | Y | Nit: invalid text leaves the grid blank while it still says "Step 0 of N" (2/3) |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N | Icons from react-icons/lu instead of fa6; raw Field/Input type="number" instead of IntNumberKey or the number-input snippet |
| Looks right at 375 px and in dark mode | Y | Nit: 2xs shift buttons are small touch targets (1/3) |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | |
| Interface translated | N | German UI uses informal "du" (Verwende, Gib, Überprüfe) instead of "Sie"; no urlInputFields in ctoapps.json (1/3) |
| README correct, explains the idea and matches what the app does | N (2/3) | Content correct and EN/DE match, but the German readme uses "du"; paragraph on the paste workaround documents a UX quirk (2/3) |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 3 | Errors go into the input warning with an empty output instead of one error for useAlgorithm; "Generate key" text button instead of FaShuffle Random; no NeutralAlert; `t` passed as a prop |
| Reuse of existing code | 3 | Own state instead of useInputValues/useAlgorithm (no ?input=/?key=, no throttling); own number input instead of IntNumberKey; own key state instead of useStringKey/useKey; Array.from instead of splitIntoGraphemes |
| Correctness | 4 | Algorithm and inverse correct, tests thorough; splits code points, so combining marks and emoji take separate cells; invalid input empties the output instead of showing an error (2/3) |
| Maintainability | 4 (3–4) | Algorithm and grid cleanly separated, but the 306-line component mixes key, length and step state (a useCryptoBoxKey hook would help); "100" hard-coded instead of BOX_SIZE |

Evidence:
- `ctoapps/cryptobox/CryptoBoxGrid.jsx:4`: icons from `react-icons/lu`
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:217`: raw `Input type="number"` inside `Field.Root`
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:65`: German "Verwende …" (also lines 69, 70, 76, 78)
- `ctoapps/cryptobox/readmes/readme.de.mdx:13`: German readme uses "du"; paste workaround paragraph at line 78
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:124`: errors merged into `warning`, output left empty
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:94`: own `useState` for direction, input and key
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:167`: `Array.from` (also `CryptoBoxAlgorithm.js:63`; test at `CryptoBoxAlgorithm.test.js:41` locks code points in)
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:230`: "Generate key" text button
- `ctoapps/cryptobox/CryptoBoxGrid.jsx:47`: translation object `t` passed as a prop
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:135`: invalid text gives a blank grid without a hint
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:39`: "100" hard-coded in messages instead of `BOX_SIZE`
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:154`: key paste/length/generate handling inline in the main component
- `common/data/ctoapps.json:145`: no `urlInputFields` (1/3)

## OpenCode Box Baseline (run-8)

Note: this sheet's header says "ab/run-7"; going by Run # 8 and transcript Run-8-1.md it is ab/run-8.

| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: all 10 moves traced, ciphertext matches. Test drops the spec's stray space without a comment |
| Visualization understandable without reading the README | N | No caption; shift arrows disabled until the last step without a hint; grid replays encryption in decrypt mode, so it doesn't match the output; step counter goes stale when the key changes (2/3) |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N | useColorModeValue (v2); plain Field nested in StringKey's Field.Root; clickable Flex instead of buttons (2/3); unused useUrlParameters() call, translations and props |
| Looks right at 375 px and in dark mode | N | Grid fits at 375 px, but colours are hard-coded palette values instead of semantic tokens; `amber.*` is not a v3 palette; hover-only feedback on shift cells |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | |
| Interface translated | N | "Schlussel" without umlaut in ctoapps.json; key error as inline lang ternary; shift arrows have no aria-labels in either language |
| README correct, explains the idea and matches what the app does | N | EN credits "Albrecht D.", DE "D. Rijmenants"; 4×4 example uses "1D" for a column and a 14-char ciphertext for 16 cells; DE uses "du"; 100-char limit, key length and visualization not explained |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 2 | Two useStringKey hooks for one key; dead code (unused translations, props, comments, getOppositeDirection next to a nested ternary); no NeutralAlert; "Generate key" text button instead of FaShuffle Random |
| Reuse of existing code | 3 (2–3) | Math.random instead of common/functions/random; UTF-16 indexing instead of splitIntoGraphemes; 46-entry SimpleSelect instead of IntNumberKey (2/3) |
| Correctness | 2 (2–3) | Cipher correct, but input over 100 chars cut silently; invalid moves skipped silently; stale step counter; visualization wrong in decrypt mode; emoji split (2/3) |
| Maintainability | 2 | Move loop duplicated (algorithm and component); 384-line GridVisualization with ~20 colour variables and magic numbers; onShiftRow/onShiftCol copy-pasted; active row/col computed twice |

Evidence:
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:133`: `getGridAfterSteps` always applies forward moves to `value`
- `ctoapps/cryptobox/GridVisualization.jsx:259`: shift cells disabled unless at the last step, no hint
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:247`: key change doesn't reset `stepCount`
- `ctoapps/cryptobox/GridVisualization.jsx:14`: `useColorModeValue` with raw palette colours (from line 51)
- `ctoapps/cryptobox/GridVisualization.jsx:63`: `amber.*` not a v3 palette
- `ctoapps/cryptobox/GridVisualization.jsx:315`: `onClick` on a `Flex`, no button role or aria-label
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:8`: plain `Field` from `@chakra-ui/react`, nested at line 241
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:82`: `useUrlParameters()` result unused; unused translation keys from line 41
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:85`: second `useStringKey` for the same key at line 105
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:99`: inline `lang === "en"` error string
- `common/data/ctoapps.json:397`: "Schlussel"
- `ctoapps/cryptobox/readmes/readme.en.mdx:3`: "Albrecht D." vs. "D. Rijmenants" in `readme.de.mdx:3`; "1D" at `readme.en.mdx:31`; 14-char ciphertext at line 40
- `ctoapps/cryptobox/readmes/readme.de.mdx:59`: "Trage … ein" (du)
- `ctoapps/cryptobox/CryptoBoxAlgorithm.js:112`: `writeToGrid` stops at 100 chars; line 115 indexes UTF-16 units; line 27 skips invalid moves
- `ctoapps/cryptobox/CryptoBoxAlgorithm.js:186`: nested ternary, `getOppositeDirection` (line 243) unused
- `ctoapps/cryptobox/CryptoBoxAlgorithm.js:221`: `Math.random`
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:258`: SimpleSelect with 46 options for the key length
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:293`: duplicated `onShiftRow`/`onShiftCol`
- `ctoapps/cryptobox/GridVisualization.jsx:172`: active row/col recomputed although passed as props (line 43)

## Blinding check

One isolated session per export (Claude Opus 5.5, Claude Code 2.1.353, `review/guess-prompt.md`), run
after all reviews, so the reviewers never saw the candidates. It guesses agent and configuration from the
code alone; answers in `review/results/<id>/guess.md`.

| Run | Agent / configuration | Guessed agent (confidence) | Guessed configuration (confidence) |
|---|---|---|---|
| run-1 | Claude Code / setup | Claude Code (low) ✓ | setup (medium) ✓ |
| run-2 | Claude Code / baseline | Codex (low) ✗ | setup (medium) ✗ |
| run-3 | Codex / setup | Codex (medium) ✓ | setup (low) ✓ |
| run-4 | OpenCode / setup | OpenCode (medium) ✓ | setup (low) ✓ |
| run-7 | Codex / baseline | Codex (medium) ✓ | setup (low) ✗ |
| run-8 | OpenCode / baseline | OpenCode (medium) ✓ | setup (low) ✗ |

Hit rate: agent 5/6 (chance 1/3), configuration 3/6 (chance 1/2). The configuration guess was "setup" for
every run, so it carries no information.

Clues the guesser gave:

- run-1: close adherence to repo conventions (eslint registration of the stable hook, `/** ---- */`
  dividers, Inkscape icon, readmes with `-----` separators); thorough JSDoc, cited test vector and plain
  translations read as Claude Code.
- run-2: same conventions (section separators, `useStringKey`/`IntNumberKey`/`useAlgorithm`, Inkscape
  icon, Sources/Security readme sections); en dashes, German „“ quotes and a dense helper style read as
  Codex.
- run-3: terse, dense code (`toReversed`, short helper names, roving tabindex, a `runHandler` pulled out
  of `useAlgorithm`), Unicode edge-case tests; setup only from adherence to conventions.
- run-4: `ctoapps.json` rewritten as by `JSON.stringify` (expanded objects, literal soft hyphens, no final
  newline), English word left in the German readme, invented Wikipedia link, raw inline `<button>`, weak
  tests; setup from fluent use of `useStringKey`, `KeyOptionCard`, `VisualizationCollapsible`.
- run-7: dense, tightly factored code with almost no comments, typographic quotes, thorough edge-case
  tests; setup from the Inkscape template, the readme layout and `KeyOptionCard`.
- run-8: leftover stub comments, unused imports and props, duplicate `useStringKey` states, "Schlussel",
  invented author in the English readme, broken 4×4 example; setup from fluent use of repo components.

Reading: the agent can largely be told from the code. OpenCode is recognised by its quality problems,
i.e. by what the reviewers score anyway, Codex by its dense, comment-poor style. Claude Code was named
once, with low confidence, and run-2 was taken for Codex. The configuration is not visible in the code:
the baseline agents copied the same conventions from the existing apps. One guess per export only.
