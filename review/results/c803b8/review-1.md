| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: I traced all 10 moves by hand and every row matches the ciphertext; decrypt reverses the moves and flips their directions. The spec strings are 101 chars with a space at index 80; the test removed it without saying so. |
| Visualization understandable without reading the README | N | `key` is a grapheme array, so the grid treats each character as a move ("3", "R", " ") and never shifts. Arrow clicks break the key. The grid is always filled from the input, so in decrypt mode it doesn't match the output. Row/column labels are hidden on mobile. |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N | Folder layout is fine. Problems: a raw `<button>` with inline styles instead of Chakra `Button`, an invalid token `border.default`, `useCryptoBoxKey` missing from `staticHooks`, and the whole of `ctoapps.json` reformatted with no newline at the end of the file. |
| Looks right at 375 px and in dark mode | N | Top/bottom arrow rows use a fixed `cellSize` with no left offset, so they don't line up with the flex cells. Colors are hard-coded (`blue.50`/`blue.600`), the border token doesn't exist, and the shuffle button is an unstyled native button. |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | N | All of `ctoapps.json` is reformatted, `\u00AD` escapes become literal soft hyphens, an empty `Games` entry is rewritten, and there's an unneeded single `variants` entry. |
| Interface translated | Y | Nits: the key error always shows `""` instead of the bad move; typo "Bewegungformat"; the step caption shows literal backticks; `parseKey` throws English-only messages. |
| README correct, explains the idea and matches what the app does | N | German example says `0L` is "nicht gültig" (EN uses `JF`). German text contains the English word "additionally". Links go to rail fence and a non-existent German page instead of the source. Nothing says input over 100 chars is cut off or that the default key is random. |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 3 | Names and template usage follow the repo. But: raw HTML button, wrappers around encrypt/decrypt that add nothing, nested ternaries, `setStep(0)` that the effect immediately overrides, comments that are wrong ("100-character", "next move" highlight). |
| Reuse of existing code | 3 | Uses the template, `useStringKey`, `KeyOptionCard` and `VisualizationCollapsible`. But the visualization copies the algorithm's move parsing and shifting instead of importing it. `shuffle(...)[0]` should be `chooseRandom`, `split("")` should be `splitIntoGraphemes`, and the 40-entry `MOVES` list is hand-written. |
| Correctness | 2 | Encryption is correct. The visualization is broken (grapheme array, ignores direction). Input over 100 chars is silently cut off. `3U`/`AL` pass validation; the algorithm ignores them but the grid applies them as a left/up shift. No UI for random key length (a must-have). Tests for invalid characters assert nothing. |
| Maintainability | 2 | Move parsing and shifting exist twice with different behavior. `GridVisualization` is 546 lines. Grid size and key format are hard-coded in three files. The `ctoapps.json` reformat will cause merge conflicts. |

**Evidence**
- `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:4`: the space from the spec test vector is removed from the plaintext and ciphertext.
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:102`: the grapheme array `key` is passed as the move list.
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:107`: the grid is always filled from the input, whatever the direction.
- `ctoapps/cryptobox/GridVisualization.jsx:178`: row/column labels are hidden on mobile.
- `ctoapps/cryptobox/useCryptoBoxKey.jsx:142`: raw `<button>` with inline styles.
- `ctoapps/cryptobox/GridVisualization.jsx:257`: `border.default` (not a token) and hard-coded `blue.*` colors.
- `common/data/ctoapps.json:4`: unrelated entries reformatted.
- `common/data/ctoapps.json:186`: `\u00AD` replaced by a literal soft hyphen.
- `common/data/ctoapps.json:540`: unneeded single variant.
- `ctoapps/cryptobox/useCryptoBoxKey.jsx:124`: error message gets `""` instead of the invalid move.
- `ctoapps/cryptobox/readmes/readme.de.mdx:21`: valid move `0L` called "nicht gültig".
- `ctoapps/cryptobox/readmes/readme.de.mdx:45`: English word "additionally" in the German readme.
- `ctoapps/cryptobox/readmes/readme.en.mdx:56`: unrelated rail fence link; source not linked.
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:62`: wrappers around encrypt/decrypt that add nothing.
- `ctoapps/cryptobox/GridVisualization.jsx:58`: `parseMove`/`applyMoveToGrid` copied from the algorithm.
- `ctoapps/cryptobox/CryptoBoxAlgorithm.js:90`: input past 100 chars is silently cut off.
- `ctoapps/cryptobox/GridVisualization.jsx:85`: any row direction other than R is treated as L (differs from `applyMove`).
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:59`: key length fixed at 10, no UI to change it.
- `ctoapps/cryptobox/GridVisualization.jsx:411`: an effect resets the step that the shift handlers just set.
