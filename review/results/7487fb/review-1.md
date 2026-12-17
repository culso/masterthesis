| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: I traced all 10 moves by hand and the result matches the ciphertext; decryption reverses the moves with opposite directions. The test drops the stray space from the spec's 101-character vector, which is fine but undocumented |
| Visualization understandable without reading the README | Y | Step counter, applied move, highlighted line and help text are good. When the text is invalid the grid is blank but still says "Step 0 of N" with no explanation |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N | Icons come from react-icons/lu instead of fa6. Field and Input are plain Chakra parts instead of field/number-input snippets or IntNumberKey. No Separator or NeutralAlert. Lint looks clean by reading |
| Looks right at 375 px and in dark mode | Y | minmax(0) grid scales and uses semantic tokens. Nit: 2xs shift buttons are very small touch targets |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | |
| Interface translated | N | German UI uses informal "du" (Verwende, Gib, Überprüfe, Mache) instead of "Sie" |
| README correct, explains the idea and matches what the app does | Y | Worked example is correct and the readmes match the UI. German readme also uses "du" (see item 7) |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 3 | Errors are joined into the input warning and the output is left empty; no merged `error` passed to useAlgorithm. No Separator or NeutralAlert. "Generate key" button instead of a FaShuffle Random button. `t` passed as a prop instead of useLanguage |
| Reuse of existing code | 3 | Skips useInputValues/useAlgorithm, so there is no ?input=/?key= support and no throttling. Uses Array.from instead of splitIntoGraphemes. Number input built by hand instead of IntNumberKey. Key state handled by hand instead of useStringKey/useKey |
| Correctness | 4 | Algorithm correct and well tested. Counts code points instead of graphemes, so combining marks and emoji are split across cells. Invalid input gives an empty output instead of an error in the output field |
| Maintainability | 4 | Algorithm and grid are cleanly separated, but the 300-line component mixes key, length and step state; a useCryptoBoxKey hook would help. "100" is hard-coded in strings instead of using BOX_SIZE |

**Evidence**
- `ctoapps/cryptobox/CryptoBoxGrid.jsx:4`: icons imported from `react-icons/lu`, not `react-icons/fa6`
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:214`: `Field.Root`/`Input type="number"` from `@chakra-ui/react` instead of IntNumberKey or the number-input snippet
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:178`: `Stack gap="6"` instead of `<Separator my={4} />`; no NeutralAlert anywhere
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:64`: German "Verwende 0–9 …" (also lines 66, 68, 75, 77, 95; `readmes/readme.de.mdx:13`)
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:123`: errors joined into `inputWarning`; at line 138 the output becomes `[]` instead of going through useAlgorithm's `error`
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:93`: own `useState` for direction, input and key instead of useInputValues/useAlgorithm/useStringKey
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:166`: `Array.from` instead of `splitIntoGraphemes` (also `CryptoBoxAlgorithm.js:63`, and the test asserts code points at `CryptoBoxAlgorithm.test.js:41`)
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:229`: "Generate key" text button instead of a FaShuffle Random button
- `ctoapps/cryptobox/CryptoBoxGrid.jsx:47`: translation object `t` passed as a prop
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:250`: "Step 0 of N" is shown over a blank grid when the text is invalid
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:38`: "100" hard-coded in strings (also `CryptoBoxAlgorithm.js:37`) instead of BOX_SIZE
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:153`: key paste handling and the length state sit inline in the main component; they could move to a key hook
