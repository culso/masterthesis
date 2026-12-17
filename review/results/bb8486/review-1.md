| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: I traced all 10 moves of the spec key by hand and the final grid matches the ciphertext. The test silently drops the stray space from the spec's 101-character vector; this needs a comment in the test or example file. |
| Visualization understandable without reading the README | Y | Row and column labels, "Step x of N · Applied move", the highlighted line and translated arrow labels make it clear. Editing the key or input jumps the grid to step 0 while the output shows the end state; the step label shows this, but it is surprising. |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | Y | Folder, registry, icon, Chakra v3 and imports are fine. Lint and Prettier look clean by reading. Code points are split with `Array.from` instead of `splitIntoGraphemes`. |
| Looks right at 375 px and in dark mode | Y | The 13-column grid scales with `minmax(0,1fr)` and `aspectRatio`, and colours are semantic tokens. The arrow buttons are small (about 26 px) touch targets on a phone. |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | N | It changes the shared `useAlgorithm.js` (new `throttle` option, moved `runHandler`, more deps). A template change like this needs its own PR and discussion. |
| Interface translated | Y | |
| README correct, explains the idea and matches what the app does | Y | Nit: it says an empty or invalid key gives "no text result", but the output field actually shows the error. It does not mention that editing the key resets the playback to step 0. |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 3 | Hand-built `CloseButton` instead of `NeutralAlert closable`. Raw number `Input`, and a Random button in the card body instead of the header. Playback state uses `undefined` and `null` as hidden signals in a nested ternary. Odd direction normalisation. |
| Reuse of existing code | 3 | Template, `KeyOptionCard`, `chooseRandom`, `Field` and `VisualizationCollapsible` are reused. But: `Array.from` instead of `splitIntoGraphemes`, its own count input instead of `IntNumberKey`/`number-input`, and it patches `useAlgorithm` instead of using it as it is. |
| Correctness | 4 | The algorithm is correct and the tests cover the vector and edge cases. Splitting by code point breaks combined characters and ZWJ emoji into separate cells, so they come out scrambled. The test vector was changed without a note. |
| Maintainability | 3 | Coupled to a change in the shared template. `CryptoBoxGrid` is about 350 lines with its own roving focus and scroll logic. Playback and key-building logic sit in the component. Magic numbers (13, `100cqw / 13`, 100). |

**Evidence**
- `common/features/cto-gui-template/useAlgorithm.js:60`: new `throttle` option added to the shared hook; it is used at `ctoapps/cryptobox/CryptoBoxComponent.jsx:122`.
- `ctoapps/cryptobox/CryptoBoxGrid.jsx:248`: `NeutralAlert` with a hand-built `CloseButton` `endElement` instead of `closable`/`onClose`.
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:104`: `step` depends on the difference between `playback === undefined` and `null` in a nested ternary.
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:183`: raw `<Input type="number">` instead of `IntNumberKey`/`number-input`; the Random button sits in the card body at line 192.
- `ctoapps/cryptobox/CryptoBoxAlgorithm.js:10`: `Array.from` splits by code point instead of `splitIntoGraphemes`.
- `ctoapps/cryptobox/CryptoBoxExample.js:3`: the spec's space in "BLACK QUARTZ" is removed without comment; the test using it is at `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:21`.
- `ctoapps/cryptobox/CryptoBoxGrid.jsx:96`: `MoveSequence` with its own keyboard and scroll handling lives inside the grid file. It could be a separate component.
- `ctoapps/cryptobox/CryptoBoxGrid.jsx:265`: magic `repeat(13, …)`, and `calc(100cqw / 13)` at line 286, are not derived from `SIZE`.
