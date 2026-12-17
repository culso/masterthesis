I'd request changes before merging. The cipher itself is correct: I traced the spec's test vector by hand through all ten moves and rows 0–5 match. The main problems are that the app manages its own input/output state instead of using the GUI template, and the German text uses informal "du".

| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: traced all 10 moves by hand, rows 0–5 match; decrypt applies the inverted moves in reverse. The spec's vector has 101 characters (space in "BLACK QUARTZ"); the test drops that space without a comment explaining why |
| Visualization understandable without reading the README | Y | Step counter, applied move, highlighted line and help text are clear. Nit: padding X looks the same as a real X |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N | Icons from react-icons/lu instead of fa6; raw Field/Input type=number instead of field/number-input snippets; doesn't use useInputValues/useAlgorithm. Lint and Prettier look clean by reading |
| Looks right at 375 px and in dark mode | Y | |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | |
| Interface translated | N | German UI uses informal "du" (Verwende, Gib, Überprüfe, Gehe, Mache) instead of "Sie"; ctoapps.json has no urlInputFields |
| README correct, explains the idea and matches what the app does | N | Content is correct and both languages match, but the German readme uses "du" (other readmes use "Sie"); the paragraph on the copy/paste workaround documents a UX quirk rather than explaining the cipher |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 3 | Errors go into `warning` with empty output instead of one merged `error` passed to `useAlgorithm`; "Generate key" button instead of a FaShuffle Random button; no NeutralAlert; `pasteKey` workaround has no comment; `t` passed as a prop |
| Reuse of existing code | 3 | Uses InputOptionsOutput, KeyOptionCard, StringKey, VisualizationCollapsible, chooseRandom. But it skips useInputValues/useAlgorithm (so no ?input=/?direction=), uses its own key state instead of useStringKey/useKey (no ?key=), writes its own number input instead of IntNumberKey, and uses Array.from instead of splitIntoGraphemes |
| Correctness | 4 | Algorithm and inverse are correct, and edge cases produce visible hints. Text is split by code points, not graphemes, so "é" (e plus a combining accent) takes 2 cells; errors appear under the input while the output stays blank |
| Maintainability | 3 | 306-line component mixes input state, key-length card and stepper (could be useCryptoBoxKey plus a visualization component); "100" is hard-coded in translations instead of using BOX_SIZE; limit of 1000 moves is arbitrary |

**Evidence**
- `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:9`: test plaintext drops the spec's space ("BLACKQUARTZ"), with no comment
- `ctoapps/cryptobox/CryptoBoxGrid.jsx:4`: icons imported from `react-icons/lu` instead of `react-icons/fa6`
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:217`: raw `<Input type="number">` instead of the number-input snippet / IntNumberKey
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:65`: German UI informal ("Verwende 0–9 …"; also lines 69, 70, 76, 78)
- `common/data/ctoapps.json:145`: cryptobox entry has no `urlInputFields`
- `ctoapps/cryptobox/readmes/readme.de.mdx:13`: German readme uses "du" ("Schreibe den Klartext …"); copy/paste workaround paragraph at line 78
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:187`: errors passed as `warning`, output empty instead of a merged `error` passed to `useAlgorithm`
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:94`: own direction/input/key state instead of useInputValues/useStringKey
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:167`: `Array.from` instead of `splitIntoGraphemes` (same at `ctoapps/cryptobox/CryptoBoxAlgorithm.js:63`)
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:240`: "100" hard-coded in the translation strings instead of using BOX_SIZE (the exact line may differ by a few)
