**Review: `cryptobox`.** The encryption is correct; I traced the test vector by hand. Most other areas need another review round before this can merge.

| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: traced all 10 moves (3R…4L) and the rows match the expected ciphertext; decryption reverses the moves, so it inverts. Nit: the test drops the space in "BLACK QUARTZ" (101 → 100 chars) without saying so; the spec's literal 101-char vector would be cut to 100 without a hint. |
| Visualization understandable without reading the README | N | No caption explaining the grid; the shift arrows only work at the last step, with no hint why; they have no aria-labels; in decrypt mode the grid applies the moves forward to the ciphertext, so it doesn't match the output |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N | Folder layout is fine. Problems: `useColorModeValue` (v2 pattern), `Field` from `@chakra-ui/react` nested inside `StringKey`'s own `Field`, a likely `jsx-no-leaked-render` error (`moves.length > 0 &&`), unused translations and dead comments, `useUrlParameters()` called with its result unused |
| Looks right at 375 px and in dark mode | N | The grid scales with flex and `aspectRatio`. But colors are hard-coded palette pairs instead of semantic tokens, `amber.*` is not a Chakra v3 palette, `gray.500` is used for text, and shift cells rely on hover styling |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | |
| Interface translated | N | "Schlussel" in `ctoapps.json` is missing the umlaut; the shift cells have no aria-labels in either language; the key error is an inline `lang === "en"` ternary instead of `translations` |
| README correct, explains the idea and matches what the app does | N | EN credits "Albrecht D." but DE says Rijmenants. The 4×4 example uses a digit for a column ("1D") and gives a 14-char ciphertext for 16 cells. German readme uses informal "du" imperatives. Neither readme explains the fixed 100-char output, the cut at 100 chars, key generation or the visualization; heading levels differ between EN and DE |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 2 | Two `useStringKey` hooks for one key; unused translation keys and ignored props (`activeRow`/`activeCol`); dead comments; nested ternary although `getOppositeDirection` exists; no `NeutralAlert`; Generate is a text button, not a Random button with `FaShuffle`; no `valueToBeCopied` |
| Reuse of existing code | 3 | Uses the template, `KeyOptionCard`, `StringKey`, `SimpleSelect` and `VisualizationCollapsible`. But `Math.random` instead of `common/functions/random`, grapheme arrays joined back to strings instead of using `splitIntoGraphemes`, a hand-built stepper, and the move loop written again in the component |
| Correctness | 2 | Cipher is correct. But: text over 100 chars is cut without a hint; output is always padded to 100 chars; invalid moves (e.g. "A D") are skipped without a hint; `stepCount` isn't reset when the key is edited, which leaves a stale state; the visualization doesn't match the output in decrypt mode; emoji can break because encryption indexes UTF-16 code units |
| Maintainability | 2 | `GridVisualization` is 384 lines with about 20 color variables and magic numbers (13, 2, 11, 46). The move-application loop exists twice (`encrypt` and `getGridAfterSteps`), as do the `onShiftRow`/`onShiftCol` handlers and the `activeRow` logic in both files |

**Evidence**
- `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:15`: test plaintext has no space, unlike the spec
- `ctoapps/cryptobox/CryptoBoxAlgorithm.js:112`: `writeToGrid` stops at 100 chars and drops the rest without a hint
- `ctoapps/cryptobox/CryptoBoxAlgorithm.js:168`: `encrypt` always returns 100 chars (padding with X)
- `ctoapps/cryptobox/CryptoBoxAlgorithm.js:27`: invalid moves are skipped without a hint
- `ctoapps/cryptobox/CryptoBoxAlgorithm.js:186`: nested ternary duplicates `getOppositeDirection` (line 243)
- `ctoapps/cryptobox/CryptoBoxAlgorithm.js:221`: `Math.random` instead of `common/functions/random`
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:8`: `Field` imported from `@chakra-ui/react`, nested at line 241 inside `StringKey`'s `Field.Root`
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:41`: most translation keys (title, stepForward, moveInfo, encrypt, …) are unused
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:82`: `useUrlParameters()` result unused
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:85`: second `useStringKey` at line 105 for the same key
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:99`: inline `lang` ternary for the error message
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:133`: visualization always applies the moves forward to `value`, whatever the direction
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:165`: dead "Handle reset / Handle play" comments
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:247`: editing the key doesn't reset `stepCount`
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:267`: text "Generate key" button instead of a Random button with `FaShuffle`
- `ctoapps/cryptobox/GridVisualization.jsx:14`: `useColorModeValue` with raw palette colors (line 51 ff.)
- `ctoapps/cryptobox/GridVisualization.jsx:43`: `activeRow`/`activeCol` props ignored and recomputed
- `ctoapps/cryptobox/GridVisualization.jsx:63`: `amber.*` is not a Chakra v3 palette
- `ctoapps/cryptobox/GridVisualization.jsx:222`: `moves.length > 0 &&` leaked render, plus `gray.500` text
- `ctoapps/cryptobox/GridVisualization.jsx:259`: shift cells disabled unless at the last step, with no hint
- `ctoapps/cryptobox/GridVisualization.jsx:315`: clickable `Flex` instead of a button, no aria-label
- `common/data/ctoapps.json:397`: "Schlussel" missing the umlaut
- `ctoapps/cryptobox/readmes/readme.en.mdx:3`: "Albrecht D." vs "D. Rijmenants" in DE
- `ctoapps/cryptobox/readmes/readme.en.mdx:31`: column move written as "1D"
- `ctoapps/cryptobox/readmes/readme.en.mdx:40`: ciphertext has 14 chars instead of 16
- `ctoapps/cryptobox/readmes/readme.de.mdx:59`: informal "Trage … ein" instead of "Sie"
