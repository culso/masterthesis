| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: traced all 10 moves row by row and every row matches the ciphertext. Decryption is the reverse moves with opposite directions. The spec's stray space after "BLACK"/"BJUCK" was dropped without a comment in the test |
| Visualization understandable without reading the README | Y | Nit: in decrypt mode it still steps through the encryption; this is explained only by a hint text |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | Y | |
| Looks right at 375 px and in dark mode | Y | Nit: the 24 px arrow buttons are small touch targets |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | |
| Interface translated | Y | Nit: German "Pfeiltasten" means keyboard keys; "Pfeil-Schaltflächen" is better. "Linie" should be "Zeile oder Spalte" |
| README correct, explains the idea and matches what the app does | Y | |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 4 | The visualization hint is a NeutralAlert that can't be closed. The `inverse` parameter of `applyMove` duplicates `invertMove` and the app never uses it |
| Reuse of existing code | 5 | |
| Correctness | 5 | |
| Maintainability | 4 | The 390-line visualization file holds the stepper, grid and move texts; Stepper and Grid could be separate components. Row/column direction wording is written twice (`describeMove`/`shift`) |

**Evidence**
- `ctoapps/cryptobox/CryptoboxVisualization.jsx:216`: `<NeutralAlert message={translation.hint} mb={4} />` has no `closable`/`onClose`.
- `ctoapps/cryptobox/CryptoboxAlgorithm.js:120`: `applyMove(grid, move, inverse = false)` vs. `invertMove` used by `decrypt` at `ctoapps/cryptobox/CryptoboxAlgorithm.js:188`.
- `ctoapps/cryptobox/CryptoboxVisualization.jsx:148`: one component renders the stepper (from line 218), the move tag and the 13×13 grid (from line 295).
- `ctoapps/cryptobox/CryptoboxVisualization.jsx:56`: `describeMove` and `shift` (line 60) repeat the same direction wording, and the German strings do the same again.
