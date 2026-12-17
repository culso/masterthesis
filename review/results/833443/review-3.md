| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: traced all 10 moves on the 100-char vector and the output matches the expected ciphertext; decrypt reverses it. The test removes the space from the spec's vector without saying so (the spec version is 101 chars). Roundtrip keys contain invalid moves ("3U", "A D") that are silently dropped |
| Visualization understandable without reading the README | N | Visualization always applies the moves forwards to the input, so in decrypt mode it does not show the output state. There is no caption, the current move is shown only as "3R", the shift arrows are greyed out with no explanation until the last step, and stepCount is not reset when the key or input changes |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N | Folder layout is fine. But it uses `useColorModeValue`, plain `Field` instead of the snippet, `Math.random`, and clickable `Flex` cells instead of buttons. Unused `useUrlParameters()` call, unused translations, unused props and the unused `getOppositeDirection` |
| Looks right at 375 px and in dark mode | N | The 13-column flex grid fits at 375 px, but colours are hard-coded (`white`, `gray.*`, `blue.*`) instead of semantic tokens. `amber.*` is not a theme token, and shift cells give feedback only on hover |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | |
| Interface translated | N | ctoapps.json has "Schlussel" without the umlaut. The key error is an inline `lang` ternary instead of the translations object. Shift arrows have no aria-labels in either language |
| README correct, explains the idea and matches what the app does | N | EN credits "Albrecht D." while DE credits "D. Rijmenants". The 4×4 example uses "1D" for a column and its ciphertext is 14 chars instead of 16. German uses informal "du" ("Trage", "Wende"). Visualization, key length, the 100-char limit and skipping of invalid moves are not explained |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 2 | Two `useStringKey` instances for one key. No merged `error` variable and no NeutralAlert. Text "Generate key" button instead of FaShuffle Random. Dead translations, comments and props. Nested ternary in decrypt duplicates the exported `getOppositeDirection` |
| Reuse of existing code | 3 | Uses the template, KeyOptionCard and VisualizationCollapsible. But `Math.random` instead of `common/functions/random`, a SimpleSelect with 46 entries instead of IntNumberKey/number-input, plain `Field` instead of the snippet, and the string is indexed by code unit instead of using graphemes |
| Correctness | 2 | Cipher logic is right, but text over 100 chars is cut off silently, invalid moves are dropped silently, emoji are split, the visualization is wrong in decrypt mode, the step counter can go stale, and the README example is wrong |
| Maintainability | 2 | GridVisualization is 384 lines with ~30 colour hooks and magic 13/65. Move application is duplicated in the component and the algorithm, onShiftRow/onShiftCol are copy-pasted, and active row/col is computed twice |

**Evidence**
- `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:15`: the space is removed from the spec plaintext/ciphertext; line 46 uses the key "5R 3U A D 7L 9R", which contains invalid moves.
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:133`: `getGridAfterSteps` always applies forward moves to `value`, whatever the direction.
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:116`: `stepCount` is never reset when the key or input changes.
- `ctoapps/cryptobox/GridVisualization.jsx:14`: `useColorModeValue` import (v2 pattern); line 315 has an `onClick` on a `Flex` with no button role or aria-label.
- `ctoapps/cryptobox/GridVisualization.jsx:63`: `amber.50` and other non-existent or hard-coded colour tokens; line 312 has hover-only feedback.
- `common/data/ctoapps.json:397`: "Schlussel".
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:99`: inline `lang === "en"` error string instead of the translations object.
- `ctoapps/cryptobox/readmes/readme.en.mdx:3`: "Albrecht D." vs `readme.de.mdx:3` "D. Rijmenants"; `readme.en.mdx:40` 14-char ciphertext for a 16-cell grid; `readme.en.mdx:31` "1D" as a column move.
- `ctoapps/cryptobox/readmes/readme.de.mdx:59`: informal "Trage … ein".
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:85`: first `useStringKey`, duplicated at line 105; line 82 has the unused `useUrlParameters()`; line 42 has unused translation keys.
- `ctoapps/cryptobox/CryptoBoxAlgorithm.js:221`: `Math.random` instead of `common/functions/random`.
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:258`: SimpleSelect with 46 options for the key length; line 8 imports plain `Field` from `@chakra-ui/react`.
- `ctoapps/cryptobox/CryptoBoxAlgorithm.js:112`: `writeToGrid` silently cuts off after 100 chars; line 115 indexes by UTF-16 code unit; line 27 silently skips invalid moves.
- `ctoapps/cryptobox/CryptoBoxAlgorithm.js:186`: nested ternary while `getOppositeDirection` (line 243) goes unused.
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:293`: duplicated `onShiftRow`/`onShiftCol` handlers; line 133 repeats the move loop from `encrypt`.
- `ctoapps/cryptobox/GridVisualization.jsx:172`: active row/col computed again although passed in as props (line 43); line 105 has the unused `shiftLabel`.
