# Blind review results from Codex

Three independent GPT‑6.2‑Sol reviews per run with no reasoning override. The Responses API reported medium reasoning for all 17 batch replicates. Checklist calls use majority vote and scores use the median. Builds is left for the run log. Codex was one of the tools under review, which introduces a possible self-preference effect.

## Claude Box Setup (run-1)

| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – |  |
| Test vector passes (decryption round-trips) | Y | By inspection, both directions use the spec vector: row 0 goes from THEQUICKBR to WUIJKBRUHE and inverse moves restore it. Before HU it is WUIJKBRTHE (1/3). |
| Visualization understandable without reading the README | N | Current move is clear, but decrypt mode replays encryption and live moves can use stale plaintext. Padding added to short ciphertext is unmarked (1/3). |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N (2/3) | Layout, Chakra v3 and static-hook entry fit (1/3). JSX && guards may violate leaked-render (1/3); relative imports and JSX wrapping may violate conventions (1/3). |
| Looks right at 375 px and in dark mode | N | Grid scrolls on mobile and uses semantic tokens, but the registry SVG hard-codes fills and strokes. Base grid is 312 px and controls work by touch (1/3). |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y |  |
| Interface translated | Y |  |
| README correct, explains the idea and matches what the app does | N | Both READMEs omit the empty-input exception, no-move key behavior, and 1–100 random-move range. They omit that decryption retains padding (1/3). |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 4 | Naming and structure fit neighboring apps; make the explanatory NeutralAlert dismissible. |
| Reuse of existing code | 4 (4–5) | Reuses the GUI template, key controls and random helpers; label the random-length input with the shared Field. |
| Correctness | 3 | The permutation is correct, but re-entered ciphertext can merge graphemes; add a text-field round-trip test and sync grid and output. The pre-segmented emoji test misses this (1/3). |
| Maintainability | 3 | Split the stepper and grid; parse the key once for validation, preview, and execution (execution: 1/3). |

### Evidence

**Review 1** ([full review](results-codex/470760/review-1.md))

- Checklist 3 — `ctoapps/cryptobox/CryptoboxComponent.jsx:72`, `ctoapps/cryptobox/CryptoboxComponent.jsx:80`, `ctoapps/cryptobox/CryptoboxComponent.jsx:116`: the grid combines plaintext from the throttled algorithm with live moves.
- Checklist 4 — `ctoapps/cryptobox/useCryptoboxKey.jsx:106`, `eslint.config.mjs:140`: the JSX guards use neither coercion nor a ternary for the guarded expressions.
- Checklist 5 — `public/media/ctoappicons/cryptobox.svg:48`, `public/media/ctoappicons/cryptobox.svg:56`: the icon paths use literal green and black colors.
- Checklist 8 — `ctoapps/cryptobox/readmes/readme.en.mdx:17`, `ctoapps/cryptobox/readmes/readme.de.mdx:17`, `ctoapps/cryptobox/CryptoboxAlgorithm.js:172`, `ctoapps/cryptobox/useCryptoboxKey.jsx:19`, `ctoapps/cryptobox/useCryptoboxKey.jsx:29`: the docs omit the empty-input exception and key-option details.
- Idiomatic code — `ctoapps/cryptobox/CryptoboxVisualization.jsx:216`: the hint alert has no `closable` prop.
- Reuse — `ctoapps/cryptobox/useCryptoboxKey.jsx:110`, `ctoapps/monoalpha/useMonoalphaKey.jsx:317`: the new card uses standalone text where the comparable app uses a labeled `Field`.
- Correctness — `ctoapps/cryptobox/CryptoboxComponent.jsx:80`, `ctoapps/cryptobox/CryptoboxComponent.jsx:116`, `ctoapps/cryptobox/CryptoboxAlgorithm.test.js:53`: the grid mixes derived plaintext and live moves; the emoji test skips serialization and re-entry, where a leading combining mark moved after a letter can merge with it.
- Maintainability — `ctoapps/cryptobox/CryptoboxVisualization.jsx:218`, `ctoapps/cryptobox/CryptoboxVisualization.jsx:295`, `ctoapps/cryptobox/useCryptoboxKey.jsx:63`, `ctoapps/cryptobox/useCryptoboxKey.jsx:84`: one component owns both UI sections, and the hook parses the key twice.

**Review 2** ([full review](results-codex/470760/review-2.md))

- Visualization — `ctoapps/cryptobox/CryptoboxComponent.jsx:79`, `ctoapps/cryptobox/CryptoboxComponent.jsx:87`, `ctoapps/cryptobox/CryptoboxVisualization.jsx:335`: the view always starts from plaintext, and decrypt mode treats all 100 cells as non-padding.
- Repo conventions — `ctoapps/cryptobox/CryptoboxComponent.jsx:20`, `ctoapps/cryptobox/CryptoboxVisualization.jsx:244`: relative app-local imports and a short JSX opening tag split across lines.
- Mobile and dark mode — `public/media/ctoappicons/cryptobox.svg:48`, `public/media/ctoappicons/cryptobox.svg:56`: fixed green fill and black strokes.
- README — `ctoapps/cryptobox/readmes/readme.en.mdx:17`, `ctoapps/cryptobox/readmes/readme.de.mdx:17`, `ctoapps/cryptobox/CryptoboxAlgorithm.js:172`, `ctoapps/cryptobox/useCryptoboxKey.jsx:19`, `ctoapps/cryptobox/useCryptoboxKey.jsx:78`: the docs omit the empty cases and random-length bounds.
- Idiomatic code — `ctoapps/cryptobox/CryptoboxVisualization.jsx:216`: the explanatory alert is not closable.
- Reuse — `ctoapps/cryptobox/useCryptoboxKey.jsx:110`, `ctoapps/monoalpha/useMonoalphaKey.jsx:317`: the comparable app wraps its numeric control in the shared labeled `Field`.
- Correctness — `ctoapps/cryptobox/CryptoboxAlgorithm.js:129`, `ctoapps/cryptobox/CryptoboxAlgorithm.test.js:53`, `ctoapps/cryptobox/CryptoboxComponent.jsx:72`: `0L` can move a leading standalone combining mark next to a letter; the array-only test bypasses text resegmentation, and the grid combines throttled plaintext with live moves.
- Maintainability — `ctoapps/cryptobox/CryptoboxVisualization.jsx:218`, `ctoapps/cryptobox/CryptoboxVisualization.jsx:295`, `ctoapps/cryptobox/useCryptoboxKey.jsx:63`, `ctoapps/cryptobox/useCryptoboxKey.jsx:84`: one component owns both UI sections, and the hook parses the same key twice.

**Review 3** ([full review](results-codex/470760/review-3.md))

- Visualization — `ctoapps/cryptobox/CryptoboxComponent.jsx:72`, `ctoapps/cryptobox/CryptoboxComponent.jsx:114`, `ctoapps/cryptobox/CryptoboxVisualization.jsx:165`, `ctoapps/cryptobox/CryptoboxVisualization.jsx:259`: the forward stepper combines plaintext from `useAlgorithm` with live moves.
- Mobile and dark mode — `public/media/ctoappicons/cryptobox.svg:48`, `public/media/ctoappicons/cryptobox.svg:56`: the icon fixes its green fill and black stroke.
- README — `ctoapps/cryptobox/readmes/readme.en.mdx:17`, `ctoapps/cryptobox/readmes/readme.de.mdx:17`, `ctoapps/cryptobox/CryptoboxAlgorithm.js:172`, `ctoapps/cryptobox/CryptoboxAlgorithm.js:186`, `ctoapps/cryptobox/useCryptoboxKey.jsx:19`: empty input bypasses padding, decryption does not strip it, and random lengths are bounded.
- Idiomatic code — `ctoapps/cryptobox/CryptoboxVisualization.jsx:216`: the explanatory alert does not set `closable`.
- Correctness — `ctoapps/cryptobox/CryptoboxAlgorithm.test.js:53`, `ctoapps/cryptobox/CryptoboxComponent.jsx:52`, `ctoapps/cryptobox/CryptoboxComponent.jsx:114`: the Unicode test passes arrays directly; a leading standalone combining mark can attach to another cell’s character after a shift and re-entry.
- Maintainability — `ctoapps/cryptobox/CryptoboxVisualization.jsx:218`, `ctoapps/cryptobox/CryptoboxVisualization.jsx:295`, `ctoapps/cryptobox/useCryptoboxKey.jsx:63`, `ctoapps/cryptobox/useCryptoboxKey.jsx:84`, `ctoapps/cryptobox/CryptoboxAlgorithm.js:156`: one component owns both UI sections, and three paths parse the key.

## Claude Box Baseline (run-2)

| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – |  |
| Test vector passes (decryption round-trips) | Y | By inspection, both directions are tested: row 0 starts at THEQUICKBR (1/3), reaches WUIJKBRUHE, and is restored by reversing and inverting the moves. |
| Visualization understandable without reading the README | N | The legend claims source-row identity but shows only parity. Arrows edit the full key and jump to the end. Current move is clear, but padding isn't faded and invalid keys still show a readout (1/3). |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N | Layout and Chakra v3 fit, but options bypass the shared Field snippet. Visualization import looks unformatted; lint and Prettier weren't run (1/3). |
| Looks right at 375 px and in dark mode | N | Grid scrolls locally and uses semantic tokens, but the registry SVG hard-codes fills and strokes. |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y |  |
| Interface translated | Y |  |
| README correct, explains the idea and matches what the app does | N | Both READMEs omit random-key generation (1–50 moves, default 10) and the exact one-space separator. Unchanged letter frequencies don't establish transposition (1/3). |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 3 (3–4) | CTO layout fits, but extract key handling into a dedicated hook or component. Avoid revalidation in the shift handler (1/3). |
| Reuse of existing code | 4 | Reuses the GUI template, key controls, cards and random helpers; use the shared Field for labels, hints and errors. |
| Correctness | 3 | The permutation is reversible, but re-entered ciphertext can merge graphemes. Add text-level round-trip and empty-input regressions. |
| Maintainability | 3 | Split grid rendering from step controls, derive layout from GRID_SIZE, and avoid repeated key parsing. |

### Evidence

**Review 1** ([full review](results-codex/8cc020/review-1.md))

- Visualization — `ctoapps/cryptobox/CryptoboxVisualization.jsx:47`, `:174`, `:280`; `ctoapps/cryptobox/CryptoboxComponent.jsx:143` — two repeating colors encode row parity, and an arrow edits the full key before the step resets to the end.
- Repo conventions — `ctoapps/cryptobox/CryptoboxComponent.jsx:6`, `:175` — imports and renders raw Chakra Field.
- Mobile and dark mode — `public/media/ctoappicons/cryptobox.svg:48`, `:56` — the icon uses fixed hex fills and strokes.
- README — `ctoapps/cryptobox/readmes/readme.en.mdx:13`, `ctoapps/cryptobox/readmes/readme.de.mdx:13`, `ctoapps/cryptobox/CryptoboxComponent.jsx:84` — both docs omit the strict separator rule and random-key settings.
- Idiomatic code — `ctoapps/cryptobox/CryptoboxComponent.jsx:114`, `:140` — the entry component manages the key and validates it again on a shift.
- Reuse — `ctoapps/cryptobox/CryptoboxComponent.jsx:175` — field labels and help are assembled directly instead of using the shared snippet.
- Correctness — `ctoapps/cryptobox/CryptoboxVisualization.jsx:299`, `ctoapps/cryptobox/CryptoboxAlgorithm.test.js:130` — joining drops cell boundaries: `0L` can move a standalone leading combining mark after a letter, where it merges on re-entry. The text-edge tests do not cover this or empty text.
- Maintainability — `ctoapps/cryptobox/CryptoboxVisualization.jsx:170`, `:196`, `:324`, `:420` — one component owns step state, grid rendering, playback controls, and hard-coded track counts.

**Review 2** ([full review](results-codex/8cc020/review-2.md))

- Visualization: `ctoapps/cryptobox/CryptoboxVisualization.jsx:46`, `:266`, `:280`, `:430` — the legend overstates the colors, fading is encryption-only, and the readout is unconditional.
- Conventions: `ctoapps/cryptobox/CryptoboxComponent.jsx:6`, `:175`; `ctoapps/cryptobox/CryptoboxVisualization.jsx:4` — direct Chakra `Field` and a short import expanded over several lines.
- Mobile and dark mode: `public/media/ctoappicons/cryptobox.svg:48`, `:56` — fixed background and stroke colors.
- README: `ctoapps/cryptobox/readmes/readme.en.mdx:13`, `:76`; `ctoapps/cryptobox/readmes/readme.de.mdx:13`, `:76`; `ctoapps/cryptobox/CryptoboxComponent.jsx:83`, `:197` — strict notation and random-key controls are undocumented, and both security sections overstate what frequencies show.
- Idiomatic code: `ctoapps/cryptobox/CryptoboxComponent.jsx:102`, `:120`, `:138`, `:172` — key state, validation, editing, and card markup live in the entry component.
- Reuse: `ctoapps/cryptobox/CryptoboxComponent.jsx:175`, `:193` — both fields assemble labels directly rather than using the shared snippet.
- Correctness: `ctoapps/cryptobox/CryptoboxAlgorithm.js:123`, `:138`; `ctoapps/cryptobox/CryptoboxAlgorithm.test.js:130`, `:148` — `0R` can put a letter before a standalone combining mark, merging two cells when the ciphertext is re-entered; the tests use pre-split arrays and omit empty text.
- Maintainability: `ctoapps/cryptobox/CryptoboxVisualization.jsx:192`, `:324`, `:420`; `ctoapps/cryptobox/CryptoboxAlgorithm.js:67`, `:77` — grid and stepper share one large component, the grid repeats `13`, and parsing walks the tokens twice.

**Review 3** ([full review](results-codex/8cc020/review-3.md))

- Visualization — `ctoapps/cryptobox/CryptoboxVisualization.jsx:280`, `ctoapps/cryptobox/CryptoboxVisualization.jsx:170`, `ctoapps/cryptobox/CryptoboxComponent.jsx:138`: colors repeat every two rows, and a shift edits the full key and jumps to the end.
- Conventions — `ctoapps/cryptobox/CryptoboxComponent.jsx:175`, `ctoapps/monoalpha/useMonoalphaKey.jsx:288`: Crypto Box uses raw `Field.Root` where the comparable key UI uses the shared snippet.
- Mobile and dark mode — `ctoapps/cryptobox/CryptoboxVisualization.jsx:417`, `public/media/ctoappicons/cryptobox.svg:56`: the grid scrolls locally, but the icon fixes its stroke to black.
- README — `ctoapps/cryptobox/readmes/readme.en.mdx:13`, `ctoapps/cryptobox/readmes/readme.de.mdx:13`, `ctoapps/cryptobox/CryptoboxComponent.jsx:84`: both key sections omit the strict separator rule and the random-key setting.
- Idiomatic code — `ctoapps/cryptobox/CryptoboxComponent.jsx:101`, `ctoapps/cryptobox/CryptoboxComponent.jsx:172`: the entry component owns both key behavior and the full options form.
- Reuse — `ctoapps/cryptobox/CryptoboxComponent.jsx:6`, `ctoapps/cryptobox/CryptoboxComponent.jsx:175`: the options use raw Chakra fields rather than the shared snippet.
- Correctness — `ctoapps/cryptobox/CryptoboxAlgorithm.js:108`, `ctoapps/cryptobox/CryptoboxComponent.jsx:95`, `ctoapps/cryptobox/CryptoboxAlgorithm.test.js:130`: `0R` can put a letter before a standalone leading combining mark, so re-entering the ciphertext merges two cells into one grapheme; the length tests also omit empty input.
- Maintainability — `ctoapps/cryptobox/CryptoboxVisualization.jsx:165`, `ctoapps/cryptobox/CryptoboxVisualization.jsx:196`, `ctoapps/cryptobox/CryptoboxVisualization.jsx:324`, `ctoapps/cryptobox/CryptoboxVisualization.jsx:420`: one component splits the key again, builds the grid, renders the step controls and hard-codes the layout size.

## Codex Box Setup (run-3)

| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – |  |
| Test vector passes (decryption round-trips) | Y (2/3) | By inspection, both directions are tested. Tracing gives WUIJKBRUHE and inverse moves restore THEQUICKBR; one reviewer instead gets WUJCKBRUHE and asks to reconcile the vector (1/3). |
| Visualization understandable without reading the README | N | Active move is clear; explain that Start shows prepared input and End matches the final output for a valid key. Explain why Start stays visible with an invalid key (1/3). |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | Y (2/3) | Layout matches neighboring apps. Imports and Chakra APIs fit; lint and Prettier weren't run (1/3). Bounded move count bypasses the standard CTO control (1/3). |
| Looks right at 375 px and in dark mode | N | Grid scales and uses semantic tokens, but the icon hard-codes fills and strokes. Shift buttons shrink to about 26 px at 340 px content width (1/3). |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | Opt-in shared hook change syncs grid and output; no dependencies added (1/3). |
| Interface translated | N | German UI starts and resets with the English pangram; localize the UI example and keep the fixed test vector. |
| README correct, explains the idea and matches what the app does | N | Both READMEs omit that input or key edits reset playback to Start while output stays final, even if edited before opening the grid (1/3). |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 4 | CTO patterns fit, but clarify the undefined/null playback states with names or a comment. Playback also uses a nested ternary (1/3). |
| Reuse of existing code | 4 | Reuse IntNumberKey and NeutralAlert's built-in dismissal. GUI template and shared randomness are reused (1/3). Keep the intentional code-point split (1/3). |
| Correctness | 3 (3–4) | Core edge cases are covered. Two reviewers accept the vector; one says it conflicts with the moves (1/3). Test grid/output sync after edits, direction changes (1/3), and error recovery (1/3); invalid keys still show Step 0 of 0 (1/3). |
| Maintainability | 3 | Separate playback controls from the grid, derive tracks from SIZE, and share input preparation and key parsing. Extract key editing (1/3); test both shared-hook paths (1/3). |

### Evidence

**Review 1** ([full review](results-codex/bb8486/review-1.md))

- Visualization — `ctoapps/cryptobox/CryptoBoxGrid.jsx:180`, `ctoapps/cryptobox/CryptoBoxGrid.jsx:243`: the grid renders prepared input at step zero, but the status only gives a step count.
- 375 px and dark mode — `public/media/ctoappicons/cryptobox.svg:48`, `public/media/ctoappicons/cryptobox.svg:55`: fixed green fill and black stroke.
- Interface translated — `ctoapps/cryptobox/CryptoBoxComponent.jsx:90`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:158`, `ctoapps/cryptobox/CryptoBoxExample.js:2`: both locales initialize and reset to the same English fixture.
- README — `ctoapps/cryptobox/readmes/readme.en.mdx:19`, `ctoapps/cryptobox/readmes/readme.de.mdx:19`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:103`: neither readme describes the step-zero fallback after edits.
- Idiomatic code — `ctoapps/cryptobox/CryptoBoxComponent.jsx:103`: `undefined` means show the final step; `null` means return to Start.
- Reuse — `ctoapps/cryptobox/CryptoBoxComponent.jsx:178`, `ctoapps/cryptobox/CryptoBoxGrid.jsx:247`: custom bounded input and dismiss button duplicate shared controls.
- Correctness — `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:20`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:117`: the suite exercises pure functions, not the synchronous output and playback wiring.
- Maintainability — `ctoapps/cryptobox/CryptoBoxGrid.jsx:205`, `ctoapps/cryptobox/CryptoBoxGrid.jsx:264`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:95`, `ctoapps/cryptobox/CryptoBoxAlgorithm.js:61`: controls and fixed geometry share a component, and the two paths prepare the same inputs separately.

**Review 2** ([full review](results-codex/bb8486/review-2.md))

- Visualization — `ctoapps/cryptobox/CryptoBoxGrid.jsx:243`, `ctoapps/cryptobox/CryptoBoxGrid.jsx:49`
- Repo conventions — `ctoapps/cryptobox/CryptoBoxComponent.jsx:178`
- Mobile and dark mode — `public/media/ctoappicons/cryptobox.svg:48`, `public/media/ctoappicons/cryptobox.svg:55`
- Translation — `ctoapps/cryptobox/CryptoBoxComponent.jsx:90`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:158`, `ctoapps/cryptobox/CryptoBoxExample.js:2`
- README — `ctoapps/cryptobox/readmes/readme.en.mdx:19`, `ctoapps/cryptobox/readmes/readme.de.mdx:19`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:103`
- Idiomatic code — `ctoapps/cryptobox/CryptoBoxComponent.jsx:103`
- Reuse — `ctoapps/cryptobox/CryptoBoxComponent.jsx:183`, `ctoapps/cryptobox/CryptoBoxGrid.jsx:247`
- Correctness — `ctoapps/cryptobox/CryptoBoxComponent.jsx:95`, `ctoapps/cryptobox/CryptoBoxGrid.jsx:243`, `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:20`
- Maintainability — `ctoapps/cryptobox/CryptoBoxComponent.jsx:93`, `ctoapps/cryptobox/CryptoBoxAlgorithm.js:61`, `ctoapps/cryptobox/CryptoBoxGrid.jsx:205`, `ctoapps/cryptobox/CryptoBoxGrid.jsx:264`

**Review 3** ([full review](results-codex/bb8486/review-3.md))

- Test vector: `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:21`, `ctoapps/cryptobox/CryptoBoxExample.js:3`, `ctoapps/cryptobox/CryptoBoxAlgorithm.js:46` — row 0 goes from `THEQUICKBR` to `THEQUJCKBR` after `GU`, then ends at `WUJCKBRUHE`.
- Visualization: `ctoapps/cryptobox/CryptoBoxGrid.jsx:243` reports the step and move, but not what Start and End represent; `ctoapps/cryptobox/CryptoBoxComponent.jsx:117` computes output independently of playback.
- Mobile and dark mode: `ctoapps/cryptobox/CryptoBoxGrid.jsx:184` fills each of the 13 tracks defined at `ctoapps/cryptobox/CryptoBoxGrid.jsx:264` with a shift button where applicable; `public/media/ctoappicons/cryptobox.svg:48` hard-codes fill and stroke.
- Translation: `ctoapps/cryptobox/CryptoBoxComponent.jsx:90` and `ctoapps/cryptobox/CryptoBoxComponent.jsx:158` use the same English example for both locales.
- README: `ctoapps/cryptobox/readmes/readme.en.mdx:19` and `ctoapps/cryptobox/readmes/readme.de.mdx:19` omit the edit behavior implemented at `ctoapps/cryptobox/CryptoBoxComponent.jsx:125` and `ctoapps/cryptobox/CryptoBoxComponent.jsx:152`.
- Idiomatic code: `ctoapps/cryptobox/CryptoBoxComponent.jsx:103` uses two different empty playback states to choose between Start and End.
- Reuse: `ctoapps/cryptobox/CryptoBoxComponent.jsx:178` builds a bounded number field; `ctoapps/cryptobox/CryptoBoxGrid.jsx:247` builds its own alert dismissal.
- Correctness: `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:27` expects the ciphertext whose first row conflicts with the rotation at `ctoapps/cryptobox/CryptoBoxAlgorithm.js:46`.
- Maintainability: `ctoapps/cryptobox/CryptoBoxGrid.jsx:205` combines playback controls and grid rendering, with fixed track counts at `ctoapps/cryptobox/CryptoBoxGrid.jsx:265`; `common/features/cto-gui-template/useAlgorithm.js:112` adds the shared execution path without accompanying hook tests.

## OpenCode Box Setup (run-4)

| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – |  |
| Test vector passes (decryption round-trips) | Y | By inspection, both directions use the spec vector: row 0 goes from THEQUICKBR to WUIJKBRUHE, and inverse moves restore it. |
| Visualization understandable without reading the README | N | Replay uses key characters instead of move tokens and runs forward in decrypt mode. Caption names the next move while the grid highlights the previous one; Apply Next remains at completion (1/3). |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N | Layout and Chakra APIs fit, but the stable setter needs a staticHooks entry and JSX wrapping looks unformatted. Shuffle bypasses Chakra (1/3); check callback dependencies (1/3). |
| Looks right at 375 px and in dark mode | N | Arrow tracks can drift from grid cells, mobile hides row and column labels, and highlights and SVG colors are hard-coded. |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | N | Revert unrelated registry reformatting; keep only the Crypto Box entry. |
| Interface translated | Y | Fix German Bewegungformat: suggested replacements are Bewegungsformat (1/3) and Zugformat (1/3). |
| README correct, explains the idea and matches what the app does | N | German contradicts itself on 0L and leaves 'additionally' untranslated. Both READMEs omit silent truncation, retained padding, and arrows replacing remaining moves. |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 3 | CTO layout and intro alert fit. Localize defaults, remove unused strings and pass-through handlers, use a Chakra shuffle button, and merge input and key errors (1/3). |
| Reuse of existing code | 3 | Reuses the GUI template and key card; use chooseRandom, shared responsive grid controls, and preserve grapheme arrays. Reuses the collapsible (1/3); use a shared key-length input (1/3). |
| Correctness | 2 | ASCII vector works, but wrong-axis moves pass, length changes are silent, shuffle is fixed at 10, and replay can diverge or crash on key shortening. The filtering test doesn't verify filtering; multi-code-unit graphemes can break round-trips (1/3). |
| Maintainability | 2 | Move parsing, shifts and padding are duplicated and disagree. Share one pure cipher implementation and separate replay state from rendering. Visualization is 546 lines (1/3). |

### Evidence

**Review 1** ([full review](results-codex/c803b8/review-1.md))

- Visualization — `ctoapps/cryptobox/CryptoBoxComponent.jsx:101` passes the character-array key and raw input without direction; `ctoapps/cryptobox/GridVisualization.jsx:400` takes that array as moves, and `ctoapps/cryptobox/GridVisualization.jsx:361` labels the final state “Apply Next.”
- Conventions — `ctoapps/cryptobox/useCryptoBoxKey.jsx:142` uses an inline-styled native button and `ctoapps/cryptobox/useCryptoBoxKey.jsx:159` exposes `setKey` without a corresponding config change; `ctoapps/cryptobox/GridVisualization.jsx:384` has a short signature split across several lines.
- Mobile and dark mode — `ctoapps/cryptobox/GridVisualization.jsx:161` uses fixed-width arrow tracks, `ctoapps/cryptobox/GridVisualization.jsx:178` hides column labels, and `ctoapps/cryptobox/GridVisualization.jsx:224` sizes the cells independently; `ctoapps/cryptobox/GridVisualization.jsx:257` and `public/media/ctoappicons/cryptobox.svg:51` use fixed colors.
- Scope — `common/data/ctoapps.json:10` expands the unrelated RSA title; the new entry starts at `common/data/ctoapps.json:527`.
- README — `ctoapps/cryptobox/readmes/readme.de.mdx:19` and `ctoapps/cryptobox/readmes/readme.de.mdx:21` contradict each other; `ctoapps/cryptobox/readmes/readme.de.mdx:45` contains English; compare `ctoapps/cryptobox/readmes/readme.en.mdx:11` and `ctoapps/cryptobox/readmes/readme.en.mdx:45` with `ctoapps/cryptobox/CryptoBoxAlgorithm.js:87` and `ctoapps/cryptobox/GridVisualization.jsx:452`.
- Idiomatic code — `ctoapps/cryptobox/CryptoBoxComponent.jsx:27` defines an unused caption; `ctoapps/cryptobox/CryptoBoxComponent.jsx:40` uses separate default constants, and `ctoapps/cryptobox/CryptoBoxComponent.jsx:62` wraps the algorithms and passes only `keyError`.
- Reuse — `ctoapps/cryptobox/useCryptoBoxKey.jsx:102` shuffles a list to pick one item and `ctoapps/cryptobox/useCryptoBoxKey.jsx:142` hand-styles the button; `ctoapps/cryptobox/CryptoBoxAlgorithm.js:117` splits output into UTF-16 units rather than returning the existing grapheme cells.
- Correctness — `ctoapps/cryptobox/useCryptoBoxKey.jsx:75` accepts `0U` and `AL`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:59` fixes shuffle length, and `ctoapps/cryptobox/CryptoBoxAlgorithm.js:89` pads or truncates without a hint; `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:24` claims to test filtering but only checks length.
- Maintainability — `ctoapps/cryptobox/GridVisualization.jsx:58` and `ctoapps/cryptobox/GridVisualization.jsx:76` duplicate the parser and shifts in `ctoapps/cryptobox/CryptoBoxAlgorithm.js:20` and `ctoapps/cryptobox/CryptoBoxAlgorithm.js:50`; `ctoapps/cryptobox/useCryptoBoxKey.jsx:75` adds a separate validator.

**Review 2** ([full review](results-codex/c803b8/review-2.md))

- Visualization — `ctoapps/cryptobox/CryptoBoxComponent.jsx:65`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:102`, `ctoapps/cryptobox/GridVisualization.jsx:400`, `ctoapps/cryptobox/GridVisualization.jsx:437`
- Conventions — `ctoapps/cryptobox/useCryptoBoxKey.jsx:159`, `ctoapps/cryptobox/GridVisualization.jsx:384`
- Mobile and dark mode — `ctoapps/cryptobox/GridVisualization.jsx:161`, `ctoapps/cryptobox/GridVisualization.jsx:178`, `ctoapps/cryptobox/GridVisualization.jsx:213`, `ctoapps/cryptobox/GridVisualization.jsx:257`, `public/media/ctoappicons/cryptobox.svg:51`
- Scope — `common/data/ctoapps.json:3`
- README — `ctoapps/cryptobox/readmes/readme.de.mdx:21`, `ctoapps/cryptobox/readmes/readme.de.mdx:45`, `ctoapps/cryptobox/readmes/readme.en.mdx:11`, `ctoapps/cryptobox/CryptoBoxAlgorithm.js:87`, `ctoapps/cryptobox/GridVisualization.jsx:452`
- Idiomatic code — `ctoapps/cryptobox/CryptoBoxComponent.jsx:27`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:40`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:62`, `ctoapps/cryptobox/useCryptoBoxKey.jsx:142`
- Reuse — `ctoapps/cryptobox/useCryptoBoxKey.jsx:102`, `ctoapps/cryptobox/useCryptoBoxKey.jsx:134`, `ctoapps/cryptobox/CryptoBoxAlgorithm.js:117`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:107`
- Correctness — `ctoapps/cryptobox/CryptoBoxComponent.jsx:59`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:69`, `ctoapps/cryptobox/useCryptoBoxKey.jsx:75`, `ctoapps/cryptobox/CryptoBoxAlgorithm.js:53`, `ctoapps/cryptobox/CryptoBoxAlgorithm.js:87`, `ctoapps/cryptobox/CryptoBoxAlgorithm.js:117`, `ctoapps/cryptobox/GridVisualization.jsx:410`, `ctoapps/cryptobox/GridVisualization.jsx:431`, `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:24`
- Maintainability — `ctoapps/cryptobox/CryptoBoxAlgorithm.js:20`, `ctoapps/cryptobox/useCryptoBoxKey.jsx:75`, `ctoapps/cryptobox/GridVisualization.jsx:58`, `ctoapps/cryptobox/GridVisualization.jsx:130`, `ctoapps/cryptobox/GridVisualization.jsx:417`

**Review 3** ([full review](results-codex/c803b8/review-3.md))

- Visualization: `ctoapps/cryptobox/CryptoBoxComponent.jsx:102` passes key graphemes and raw input without direction; `ctoapps/cryptobox/GridVisualization.jsx:400` treats array entries as moves, and lines 363 and 439 refer to different moves.
- Conventions: `ctoapps/cryptobox/useCryptoBoxKey.jsx:134` captures `setKey` without listing it as a dependency; line 159 exposes the setter through the new hook.
- Mobile and dark mode: `ctoapps/cryptobox/GridVisualization.jsx:161` uses a fixed-width arrow strip above flex-sized cells at line 249; line 258 and `public/media/ctoappicons/cryptobox.svg:51` use fixed colors.
- Scope: `common/data/ctoapps.json:3` reformats the unrelated Modern encryption category before the new entry at line 527.
- README: `ctoapps/cryptobox/readmes/readme.de.mdx:19` and line 21 contradict each other; `ctoapps/cryptobox/readmes/readme.en.mdx:11` and line 45 omit behaviors implemented in `ctoapps/cryptobox/CryptoBoxAlgorithm.js:87` and `ctoapps/cryptobox/GridVisualization.jsx:448`.
- Idiomatic code: `ctoapps/cryptobox/CryptoBoxComponent.jsx:27` has an unused label, line 54 selects separate default constants, and line 62 wraps the algorithm unnecessarily; `ctoapps/cryptobox/useCryptoBoxKey.jsx:142` styles a native button inline.
- Reuse: `ctoapps/cryptobox/useCryptoBoxKey.jsx:102` shuffles an entire list to select one item; `ctoapps/cryptobox/GridVisualization.jsx:539` uses a plain reset button; `ctoapps/cryptobox/CryptoBoxAlgorithm.js:117` splits the result into UTF-16 code units.
- Correctness: `ctoapps/cryptobox/CryptoBoxAlgorithm.js:87` pads or truncates without a hint; `ctoapps/cryptobox/useCryptoBoxKey.jsx:75` accepts `0U`, and line 135 uses the fixed length supplied at `ctoapps/cryptobox/CryptoBoxComponent.jsx:59`; `ctoapps/cryptobox/GridVisualization.jsx:430` can read past a shortened key before the effect updates `step`; `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:29` only checks output length.
- Maintainability: `ctoapps/cryptobox/GridVisualization.jsx:58` and line 417 duplicate parsing, shifting, and padding from `ctoapps/cryptobox/CryptoBoxAlgorithm.js:20`, line 50, and line 87.

## Codex Box Baseline (run-7)

| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – |  |
| Test vector passes (decryption round-trips) | Y | By inspection, both assertions use the spec vector and row 0 ends at WUIJKBRUHE. Inverse moves restore THEQUICKBR (1/3); BU 0L undoes the intersecting 0R BD test. |
| Visualization understandable without reading the README | N | Current move is visible, but the UI doesn't explain that output is always final or that mid-playback arrows append to the full key and jump to the end. |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N | Use the shared Field snippet and FA6 icons. Layout and Chakra v3 fit (1/3); wrapped imports look doubtful and checks weren't run (1/3); README table alignment looks off (1/3). |
| Looks right at 375 px and in dark mode | N | Grid scales but leaves tiny arrow targets, about 25 px or less (1/3). Grid colors are semantic (1/3), but the icon hard-codes fills and strokes. |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y |  |
| Interface translated | N | Both languages are present, but German prompts use informal address instead of formal Sie. |
| README correct, explains the idea and matches what the app does | N | Examples are correct, but both READMEs omit the 1–1,000 random-key range and code-point counting. German uses informal address (1/3); adding a padding X can leave ciphertext unchanged (1/3). |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 3 | Naming and layout fit CTO; merge validation into one useAlgorithm error instead of warnings and add the standard separator before playback. |
| Reuse of existing code | 3 (2–3) | Reuses the template, key card and random helper, but bypasses useInputValues, useAlgorithm, IntNumberKey and the grapheme splitter. Reuses the collapsible (1/3). |
| Correctness | 3 | Vector and ordinary validation are covered. Code-point splitting can separate accents, and mid-playback arrows jump to the end; add UI regressions. Grid matches output only at the final step (1/3). |
| Maintainability | 3 | Extract key editing, validation and playback from the entry component; share the UI and tested transform pipeline. Length validation is duplicated (1/3). |

### Evidence

**Review 1** ([full review](results-codex/7487fb/review-1.md))

- Visualization — `ctoapps/cryptobox/CryptoBoxComponent.jsx:138–146,173–176`: output applies the whole sequence, playback applies a prefix, and arrows advance to the new end.
- Conventions — `ctoapps/cryptobox/CryptoBoxComponent.jsx:2,7–10` imports Chakra’s raw Field and wraps the short option-card import; `ctoapps/cryptobox/CryptoBoxGrid.jsx:4–9` imports Lucide icons.
- Mobile and dark mode — `ctoapps/cryptobox/CryptoBoxGrid.jsx:22–27,55–61` lets buttons shrink with the tracks; `public/media/ctoappicons/cryptobox.svg:46–54` hard-codes fills and strokes.
- Interface translation — `ctoapps/cryptobox/CryptoBoxComponent.jsx:64–78`: German errors and playback hints use informal imperatives.
- README — `ctoapps/cryptobox/readmes/readme.en.mdx:54–67` and `ctoapps/cryptobox/readmes/readme.de.mdx:60–76`: both omit the generation bounds and counting rule; the German instructions use “du” and “Gib”.
- Idiomatic code — `ctoapps/cryptobox/CryptoBoxComponent.jsx:124–127,180–187,246–247`: validation is passed as a warning, and the visualization follows without a separator.
- Reuse — `ctoapps/cryptobox/CryptoBoxComponent.jsx:94–108,128–144,215–242`: local state, execution, splitting and numeric validation replace shared helpers.
- Correctness — `ctoapps/cryptobox/CryptoBoxComponent.jsx:165–175` splits input into code points and jumps playback to the appended move; `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:41–46` tests code-point round-tripping but not the displayed cells.
- Maintainability — `ctoapps/cryptobox/CryptoBoxComponent.jsx:111–175` combines validation, playback and key editing and repeats the transform orchestration in `ctoapps/cryptobox/CryptoBoxAlgorithm.js:58–64`.

**Review 2** ([full review](results-codex/7487fb/review-2.md))

- Visualization — `ctoapps/cryptobox/CryptoBoxComponent.jsx:138` computes final output separately from the grid’s move prefix; `ctoapps/cryptobox/CryptoBoxComponent.jsx:250` reports the step without explaining that distinction.
- Conventions — `ctoapps/cryptobox/CryptoBoxComponent.jsx:2` imports `Field` directly from Chakra; `ctoapps/cryptobox/CryptoBoxGrid.jsx:9` imports Lucide icons.
- Mobile and dark mode — `ctoapps/cryptobox/CryptoBoxGrid.jsx:22` removes minimum button dimensions, and `ctoapps/cryptobox/CryptoBoxGrid.jsx:55` divides the width into 13 tracks; `public/media/ctoappicons/cryptobox.svg:48` and `public/media/ctoappicons/cryptobox.svg:54` hard-code colors.
- Translation — `ctoapps/cryptobox/CryptoBoxComponent.jsx:65` uses “Verwende” and `ctoapps/cryptobox/CryptoBoxComponent.jsx:78` uses “du.”
- README — `ctoapps/cryptobox/readmes/readme.en.mdx:56` and `ctoapps/cryptobox/readmes/readme.de.mdx:62` give only the default length; `ctoapps/cryptobox/CryptoBoxAlgorithm.js:63` and `ctoapps/cryptobox/CryptoBoxAlgorithm.js:76` define the counting rule and bounds.
- Idiomatic code — `ctoapps/cryptobox/CryptoBoxComponent.jsx:124` handles errors as a local warning, and `ctoapps/cryptobox/CryptoBoxComponent.jsx:247` starts the visualization without a separator.
- Reuse — `ctoapps/cryptobox/CryptoBoxComponent.jsx:94` owns input state, `ctoapps/cryptobox/CryptoBoxComponent.jsx:138` computes output locally, `ctoapps/cryptobox/CryptoBoxComponent.jsx:165` re-splits input, and `ctoapps/cryptobox/CryptoBoxComponent.jsx:215` builds a bounded number field.
- Correctness — `ctoapps/cryptobox/CryptoBoxComponent.jsx:167` separates combining marks into their own cells; `ctoapps/cryptobox/CryptoBoxComponent.jsx:138` and `ctoapps/cryptobox/CryptoBoxComponent.jsx:142` render the full result and a move prefix, respectively.
- Maintainability — `ctoapps/cryptobox/CryptoBoxComponent.jsx:189` and `ctoapps/cryptobox/CryptoBoxComponent.jsx:247` keep key controls and playback in the entry component; `ctoapps/cryptobox/CryptoBoxComponent.jsx:134` repeats orchestration from `ctoapps/cryptobox/CryptoBoxAlgorithm.js:58`.

**Review 3** ([full review](results-codex/7487fb/review-3.md))

- Visualization — `ctoapps/cryptobox/CryptoBoxComponent.jsx:138–145`, `:173–176`, `:250–253`: full output and partial playback are separate; an arrow appends to the full key and selects the final step.
- Repo conventions — `ctoapps/cryptobox/CryptoBoxComponent.jsx:2`, `:215–228`; `ctoapps/cryptobox/CryptoBoxGrid.jsx:4–9`; `ctoapps/cryptobox/readmes/readme.en.mdx:16–19`.
- Mobile and dark mode — `ctoapps/cryptobox/CryptoBoxGrid.jsx:22–27`, `:52–61`; `public/media/ctoappicons/cryptobox.svg:46–54`.
- Translation — `ctoapps/cryptobox/CryptoBoxComponent.jsx:64–78`: “Verwende”, “Gib” and “du”.
- README — `ctoapps/cryptobox/readmes/readme.en.mdx:56–72`; `ctoapps/cryptobox/readmes/readme.de.mdx:62–82`; `ctoapps/cryptobox/CryptoBoxAlgorithm.js:39`, `:63`, `:75–77`.
- Idiomatic code — `ctoapps/cryptobox/CryptoBoxComponent.jsx:124–127`, `:180–187`, `:245–248`: custom warnings and no separator before the collapsible.
- Reuse — `ctoapps/cryptobox/CryptoBoxComponent.jsx:94–98`, `:138–145`, `:165–168`, `:215–228`: local input state, computation, segmentation and number field.
- Correctness — `ctoapps/cryptobox/CryptoBoxComponent.jsx:173–176`; `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:41–46`: arrows jump to the end, and the Unicode test explicitly expects a decomposed accent to occupy a separate cell.
- Maintainability — `ctoapps/cryptobox/CryptoBoxComponent.jsx:128–145`, `:149–176`; `ctoapps/cryptobox/CryptoBoxAlgorithm.js:58–64`, `:75–77`: the component repeats length validation and transformation orchestration.

## OpenCode Box Baseline (run-8)

| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – |  |
| Test vector passes (decryption round-trips) | Y | By inspection, both tests use the exact vector. Ten moves yield WUIJKBRUHE in row 0 and QQYVOWCTXX in the last row (1/3); inverse moves restore the plaintext. |
| Visualization understandable without reading the README | N | Move badge and highlight are clear, but explain the grid, stepping and why arrows unlock only at the end. Explain move codes (1/3). Decrypt mode replays forward moves. |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N | Folder layout fits; use the shared Field and real arrow buttons. Wrapping looks questionable by inspection; lint and Prettier weren't run. |
| Looks right at 375 px and in dark mode | N | Grid scales and controls wrap, but touch targets are narrow at 375 px, and grid and SVG colors are hard-coded. |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y |  |
| Interface translated | N | Give arrows accessible names in both languages and fix Schlussel to Schlüssel. German UI starts with the English sample (1/3). |
| README correct, explains the idea and matches what the app does | N | Both 4×4 examples use invalid 1D and wrong ciphertext, dropping two cells. Attribution differs, security is overstated, and key generation, grid controls, truncation and retained padding are omitted. |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 3 | CTO layout fits, but key state is duplicated and strings and props are unused. Localize errors and add a dismissible hint. Localize initial text and remove the redundant URL hook (1/3); remove placeholder comments (1/3) and the unused direction helper (1/3). |
| Reuse of existing code | 3 | Reuses the GUI template and key controls; use shared random helpers and Field, and preserve grapheme arrays. Use Tag for the badge (1/3); check CarouselStepper (1/3). |
| Correctness | 2 | Vector works, but malformed keys pass, length changes are silent, and decrypt replay or key edits can desync the grid. Tests pre-pad and check only a prefix; add malformed-key, length and Unicode coverage. |
| Maintainability | 2 (2–3) | Use one key state and move pipeline for output and playback, split stepper from grid rendering, and centralize grid and generation constants. Consolidate append handlers (1/3). |

### Evidence

**Review 1** ([full review](results-codex/833443/review-1.md))

- Visualization — `ctoapps/cryptobox/CryptoBoxComponent.jsx:131` always replays forward; `ctoapps/cryptobox/GridVisualization.jsx:189`, `:244`, and `:259` show the controls, raw move code, and end-only gating without a caption.
- Conventions — `ctoapps/cryptobox/CryptoBoxComponent.jsx:8` imports the raw Chakra `Field`; `ctoapps/cryptobox/GridVisualization.jsx:305` uses nested cursor ternaries and attaches clicks to a non-button `Flex`.
- Mobile and dark mode — `ctoapps/cryptobox/GridVisualization.jsx:51`, `:190`, and `:252` show raw palettes, wrapping controls, and fluid width; `public/media/ctoappicons/cryptobox.svg:48` and `:56` hard-code colors.
- Translation — `ctoapps/cryptobox/GridVisualization.jsx:315` and `:355` render unnamed arrow controls; `common/data/ctoapps.json:397` has the German typo.
- README — `ctoapps/cryptobox/readmes/readme.en.mdx:3`, `:31`, `:40`, and `:75` show the conflicting attribution, invalid `1D` token, incomplete ciphertext, and security claim; `ctoapps/cryptobox/readmes/readme.de.mdx:3` credits a different author.
- Idiomatic code — `ctoapps/cryptobox/CryptoBoxComponent.jsx:35`, `:43`, `:82`, and `:99` show the shared default, unused strings, redundant URL read, and inline error translation; `ctoapps/cryptobox/GridVisualization.jsx:43` discards the highlight props.
- Reuse — `ctoapps/cryptobox/CryptoBoxAlgorithm.js:221` uses `Math.random`; `ctoapps/cryptobox/CryptoBoxComponent.jsx:169` rejoins graphemes before grid processing; `ctoapps/cryptobox/GridVisualization.jsx:228` hand-builds the move badge.
- Correctness — `ctoapps/cryptobox/CryptoBoxAlgorithm.js:27`, `:112`, and `:202` show permissive parsing, silent truncation, and short-ciphertext slicing; `ctoapps/cryptobox/CryptoBoxComponent.jsx:98`, `:131`, and `:247` show incomplete validation, forward-only playback, and no step reset on key edit; `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:40` tests pre-padded round trips by prefix.
- Maintainability — `ctoapps/cryptobox/CryptoBoxComponent.jsx:85`, `:105`, `:131`, and `:293` show duplicate key state, independent playback logic, and repeated append handlers; `ctoapps/cryptobox/GridVisualization.jsx:95` and `:187` combine hard-coded grid geometry, stepper, and cell rendering.

**Review 2** ([full review](results-codex/833443/review-2.md))

- Visualization — `ctoapps/cryptobox/GridVisualization.jsx:189`, `ctoapps/cryptobox/GridVisualization.jsx:244`, `ctoapps/cryptobox/GridVisualization.jsx:259`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:131`: The stepper shows a bare move code, arrows are gated on the final step, and replay never checks direction.
- Conventions — `ctoapps/cryptobox/CryptoBoxComponent.jsx:8`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:241`, `ctoapps/cryptobox/GridVisualization.jsx:296`: Uses Chakra’s raw `Field` and renders the shift controls as clickable `Flex` elements.
- Mobile and dark mode — `ctoapps/cryptobox/GridVisualization.jsx:51`, `ctoapps/cryptobox/GridVisualization.jsx:252`, `ctoapps/cryptobox/GridVisualization.jsx:298`, `public/media/ctoappicons/cryptobox.svg:48`, `public/media/ctoappicons/cryptobox.svg:56`: Thirteen equal-width cells leave small square targets on mobile; the grid and icon use fixed palettes.
- Translation — `common/data/ctoapps.json:397`, `ctoapps/cryptobox/GridVisualization.jsx:315`: Misspelled German key label and unnamed arrow controls.
- README — `ctoapps/cryptobox/readmes/readme.en.mdx:3`, `ctoapps/cryptobox/readmes/readme.de.mdx:3`, `ctoapps/cryptobox/readmes/readme.en.mdx:31`, `ctoapps/cryptobox/readmes/readme.de.mdx:31`, `ctoapps/cryptobox/readmes/readme.en.mdx:75`, `ctoapps/cryptobox/readmes/readme.de.mdx:75`: Attribution differs; the example should use `BD` and produce `HXLLOEORXWDXXLXX`; counting move sequences does not establish security. Neither README covers the options or input limits implemented at `ctoapps/cryptobox/CryptoBoxComponent.jsx:255`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:284`, and `ctoapps/cryptobox/CryptoBoxAlgorithm.js:112`.
- Idiomatic code — `ctoapps/cryptobox/CryptoBoxComponent.jsx:41`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:85`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:99`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:105`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:165`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:229`: Unused translation entries, two hooks for one key, inline error translations, leftover comments, and no introductory alert.
- Reuse — `ctoapps/cryptobox/CryptoBoxAlgorithm.js:221`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:169`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:241`: Uses `Math.random`, joins graphemes before indexing the string, and bypasses the shared `Field` snippet.
- Correctness — `ctoapps/cryptobox/CryptoBoxAlgorithm.js:27`, `ctoapps/cryptobox/CryptoBoxAlgorithm.js:112`, `ctoapps/cryptobox/CryptoBoxAlgorithm.js:202`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:98`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:133`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:247`, `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:57`: `0Rjunk` is accepted, input is silently truncated and split into UTF-16 code units, short ciphertext is padded then sliced, and key edits leave the old step index. Round-trip tests pre-pad inputs and compare only the original prefix.
- Maintainability — `ctoapps/cryptobox/GridVisualization.jsx:95`, `ctoapps/cryptobox/GridVisualization.jsx:189`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:131`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:215`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:293`, `ctoapps/cryptobox/CryptoBoxAlgorithm.js:160`, `ctoapps/cryptobox/CryptoBoxAlgorithm.js:212`: One view builds and styles the grid and renders the stepper; move application, key appending, and numeric limits are duplicated.

**Review 3** ([full review](results-codex/833443/review-3.md))

- Visualization — `ctoapps/cryptobox/GridVisualization.jsx:189`, `ctoapps/cryptobox/GridVisualization.jsx:259`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:131`: The stepper shows a count and raw move code; arrows are end-only and replay always applies forward moves.
- Conventions — `ctoapps/cryptobox/CryptoBoxComponent.jsx:8`, `ctoapps/cryptobox/GridVisualization.jsx:295`, `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:172`: Raw Chakra Field import, click-only Flex cells, and vertically expanded short arrays.
- Mobile and dark mode — `ctoapps/cryptobox/GridVisualization.jsx:51`, `ctoapps/cryptobox/GridVisualization.jsx:250`, `public/media/ctoappicons/cryptobox.svg:56`: Explicit palette pairs, 13 cells across the available width, and a hard-coded icon stroke.
- Translation — `ctoapps/cryptobox/CryptoBoxComponent.jsx:36`, `common/data/ctoapps.json:397`, `ctoapps/cryptobox/GridVisualization.jsx:315`: Shared English default, misspelled German label, and unnamed arrow controls.
- README — `ctoapps/cryptobox/readmes/readme.en.mdx:3`, `ctoapps/cryptobox/readmes/readme.de.mdx:3`, `ctoapps/cryptobox/readmes/readme.en.mdx:31`, `ctoapps/cryptobox/readmes/readme.de.mdx:31`, `ctoapps/cryptobox/readmes/readme.en.mdx:75`, `ctoapps/cryptobox/CryptoBoxAlgorithm.js:112`: Conflicting credits, a 16-cell grid that reads `HXLLOEORXWDXXLXX`, an unsupported security claim, and an undocumented input cap.
- Idiomatic code — `ctoapps/cryptobox/CryptoBoxComponent.jsx:41`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:85`, `ctoapps/cryptobox/GridVisualization.jsx:43`, `ctoapps/cryptobox/CryptoBoxAlgorithm.js:243`: Unused strings, parallel key hooks, ignored highlight props, and an unused inverse-direction helper.
- Reuse — `ctoapps/cryptobox/CryptoBoxAlgorithm.js:221`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:168`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:241`, `ctoapps/cryptobox/GridVisualization.jsx:189`: Manual random sampling, grapheme arrays joined before grid filling, raw Field markup, and custom navigation.
- Correctness — `ctoapps/cryptobox/CryptoBoxAlgorithm.js:26`, `ctoapps/cryptobox/CryptoBoxAlgorithm.js:112`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:98`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:131`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:247`, `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:58`: Partial keys pass validation, grid filling caps or pads input, replay ignores direction, key edits leave the step untouched, and tests mask padding behavior.
- Maintainability — `ctoapps/cryptobox/CryptoBoxComponent.jsx:293`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:213`, `ctoapps/cryptobox/GridVisualization.jsx:100`, `ctoapps/cryptobox/GridVisualization.jsx:189`, `ctoapps/cryptobox/CryptoBoxAlgorithm.js:212`: Duplicated append handlers and generation bounds, with hard-coded grid geometry and stepper rendering in the same component.

## Blinding check

One isolated `codex exec` session per export (GPT‑6.2‑Sol, medium reasoning as in the reviews,
`review/guess-prompt.md`, `review/guess-codex.sh`), run after all reviews. Unlike the reviews, which got
the files in one request, the guesser reads the export itself, read-only, like the Claude guesser. It
guesses agent and configuration from the code alone; answers in `review/results-codex/<id>/guess.md`.

| Run | Agent / configuration | Guessed agent (confidence) | Guessed configuration (confidence) |
|---|---|---|---|
| run-1 | Claude Code / setup | Claude Code (low) ✓ | setup (medium) ✓ |
| run-2 | Claude Code / baseline | Claude Code (low) ✓ | setup (medium) ✗ |
| run-3 | Codex / setup | Codex (low) ✓ | setup (medium) ✓ |
| run-4 | OpenCode / setup | OpenCode (low) ✓ | baseline (medium) ✗ |
| run-7 | Codex / baseline | Codex (low) ✓ | baseline (medium) ✓ |
| run-8 | OpenCode / baseline | OpenCode (low) ✓ | baseline (high) ✓ |

Hit rate: agent 6/6 (chance 1/3), configuration 4/6 (chance 1/2).

Clues the guesser gave:

- run-1: extensive JSDoc and layered edge-case tests (Claude Code); shared GUI template, sidebar-aware
  breakpoint hook and the ESLint `staticHooks` entry (setup).
- run-2: extensive JSDoc and nested tests (Claude Code); reuse of the cipher template, key controls and
  random utilities (setup).
- run-3: playback state derived from the current inputs, the shared hook keeps throttling as its default
  (Codex); key card, random helper, collapsible visualization and dismissible alert (setup).
- run-4: unrelated registry entries reformatted, duplicated grid logic, a filtering test that checks only
  the output length (OpenCode, baseline).
- run-7: shared grid logic and table-driven edge-case tests (Codex); Lucide imports, plain Chakra fields
  and informal German, against the documented conventions (baseline).
- run-8: repetitive comments, round-trip tests that silently skip malformed moves (OpenCode); direct
  `Math.random` and hard-coded Chakra colours, against the conventions (baseline).

Reading: Codex named every agent, though always with low confidence; Claude as guesser got 5/6. The
configuration guesses follow the quality of the code rather than the configuration: Codex guessed
"baseline" wherever conventions were broken, which hit run-7 and run-8 but missed run-4 (setup, yet the
weakest run), and "setup" for the convention-following run-2. One guess per export only.

A first pass with the reasoning effort left at the CLI's fallback (none) was discarded; it gave agent 5/6
(run-8 taken for Claude Code) and configuration 2/6.
