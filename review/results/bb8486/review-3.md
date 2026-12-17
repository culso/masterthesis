I checked the shared alert, key-card and template code against what the contribution wrote itself, and traced the full test vector by hand.

| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: traced all 10 moves, output matches spec ciphertext; space in spec vector (101 chars) silently dropped in CryptoBoxExample.js |
| Visualization understandable without reading the README | Y | Step status, highlight and arrows are clear; grid jumps to step 0 after every edit, so it no longer matches the output until "End" |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | Y | Lint/Prettier look clean by reading; splits by code points (`Array.from`) instead of `splitIntoGraphemes`, deliberate and documented |
| Looks right at 375 px and in dark mode | Y | |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | N | Shared useAlgorithm.js changed (new `throttle` flag, runHandler refactor) for one app; needs separate PR or dropping |
| Interface translated | Y | |
| README correct, explains the idea and matches what the app does | Y | Mostly a UI manual; "no text result" is wrong (an error is shown); doesn't say the grid resets to step 0 after edits |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 3 | `playback` state with undefined/null/object and nested ternary is hard to follow; NeutralAlert built with its own CloseButton; Random button not in card header; few comments in Grid |
| Reuse of existing code | 4 | Template, useStringKey, KeyOptionCard, chooseRandom used; raw `Input type="number"` instead of IntNumberKey/number-input; own key error instead of `validateKey`; closable alert not used |
| Correctness | 4 | Algorithm and inverse correct, edge cases tested and shown visibly; test vector edited without a note; grid at step 0 differs from output after edits |
| Maintainability | 3 | Grid file (348 lines) mixes MoveSequence, controls and table; magic 13 for grid tracks; app now depends on a new flag in the shared template; playback logic sits in the main component |

**Evidence**
- `common/features/cto-gui-template/useAlgorithm.js:60`: new `throttle` parameter and `immediateEncrypt` path (lines 112–151) in the shared template; also used at `ctoapps/cryptobox/CryptoBoxComponent.jsx:122`.
- `ctoapps/cryptobox/CryptoBoxExample.js:3`: the space from the spec's "BLACK QUARTZ" is removed and nothing explains why.
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:104`: nested ternary over undefined/null/object `playback`; after `setPlayback(null)` the step falls back to 0.
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:183`: raw `Input type="number"` instead of `IntNumberKey` or the `number-input` snippet.
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:96`: own error logic instead of `useStringKey({ validateKey })`.
- `ctoapps/cryptobox/CryptoBoxGrid.jsx:250`: custom `CloseButton` in `endElement` instead of `closable`/`onClose`.
- `ctoapps/cryptobox/CryptoBoxGrid.jsx:265`: magic `13` in grid templates and `calc(100cqw / 13)`.
- `ctoapps/cryptobox/CryptoBoxGrid.jsx:96`: `MoveSequence` with roving tabindex lives in the same file as the grid.
- `ctoapps/cryptobox/CryptoBoxAlgorithm.js:10`: `Array.from` (code points) instead of `splitIntoGraphemes`.
- `ctoapps/cryptobox/readmes/readme.en.mdx:25`: "produces no text result", but the output field shows an error.
