| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: I traced all 10 moves by hand and got the expected ciphertext. Decryption reverses and inverts the moves. The spec vector has a stray space (101 chars, so it would throw); the test silently drops it. |
| Visualization understandable without reading the README | Y | Minor: when the text is invalid, the grid is empty and gives no hint, while the status still reads "Step 0 of N" |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N | Icons come from `react-icons/lu` instead of `fa6`. The length field is a raw `Field`/`Input type="number"` instead of `IntNumberKey` or the number-input snippet. Lint and Prettier look clean by reading. |
| Looks right at 375 px and in dark mode | Y | |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | |
| Interface translated | N | The German UI uses "du" (Verwende, Gib, Überprüfe) instead of the formal "Sie" |
| README correct, explains the idea and matches what the app does | N | Content is correct and matches the app, but the German readme uses "du" throughout. The paste workaround paragraph documents a UX quirk instead of fixing it. |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 3 | Errors go into `warning` and the output is left empty, instead of one merged `error` for `useAlgorithm`. There is no closable `NeutralAlert`. The "Generate key" text button replaces the `FaShuffle` Random button. `t` is passed as a prop instead of using `useLanguage`. A nested ternary handles the whitespace glyphs. The component has hardly any comments. |
| Reuse of existing code | 3 | `useInputValues`/`useAlgorithm` are replaced by its own state, so there is no `?input`/`?key` URL support and no throttling. It uses `Array.from` instead of `splitIntoGraphemes`, a raw number input instead of `IntNumberKey`, and no `useKey`-based key hook. |
| Correctness | 4 | The algorithm and its inverse are correct and the tests are thorough. Text is split into code points, not graphemes, so combining marks take separate cells (and the test locks that in). The test vector differs from the spec without a note. |
| Maintainability | 4 | The algorithm is pure and the grid is a separate file. The 306-line component mixes key handling (length, paste, generate) with step state. A `useCryptoBoxKey` hook would split it. "100" is hard-coded in the messages instead of using `BOX_SIZE`. |

**Evidence**
- `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:10`: the test plaintext drops the spec's space at "BLACK QUARTZ" (the spec string has 101 chars)
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:135`: when the text is invalid, `grid` is null and the visualization shows empty cells with no hint
- `ctoapps/cryptobox/CryptoBoxGrid.jsx:4`: icons are imported from `react-icons/lu` instead of `react-icons/fa6`
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:217`: raw `Input type="number"` inside `Field.Root` instead of `IntNumberKey` or the number-input snippet
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:65`: German UI uses "Verwende"/"Gib" (du) instead of "Sie"
- `ctoapps/cryptobox/readmes/readme.de.mdx:13`: German readme uses "Schreibe…", "Öffne…" (du) throughout
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:124`: text and key errors are merged into `warning`, the output is left empty, and there is no single `error` for `useAlgorithm`
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:178`: no closable `NeutralAlert` hint at the top of the app
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:230`: "Generate key" text button instead of a `FaShuffle` Random button
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:94`: its own `useState` for direction, input and key replaces `useInputValues`/`useAlgorithm`/`useKey`
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:167`: `Array.from` instead of `splitIntoGraphemes`
- `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:41`: the test confirms that combining characters are counted as separate cells
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:154`: key handling (paste, length, generate) is inline in the main component
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:39`: "100" is hard-coded in the messages instead of using `BOX_SIZE`
