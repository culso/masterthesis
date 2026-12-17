| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: I traced rows 0, 4 and 9 of the vector and they match; tests cover encryption, decryption and round trips. Nit: the spec's space in "BLACK QUARTZ" / "BJUCK IMARTZ" was removed from the vector without a comment. |
| Visualization understandable without reading the README | Y | Labels, stepper, current move tag, highlighted line and row-by-row readout are clear. Decryption is explained only by a hint and can't be stepped through. |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | Y | Judged by reading. `staticHooks` entry was added. Nit: the explanatory NeutralAlert is not closable. |
| Looks right at 375 px and in dark mode | Y | |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | |
| Interface translated | Y | |
| README correct, explains the idea and matches what the app does | Y | Nit: the EN example says "from the source" but omits the source's space; the DE readme has a source sentence that the EN one lacks. |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 4 | The hint alert is not closable; the `&&`/`||` chain for the length warning is hard to read. |
| Reuse of existing code | 5 | |
| Correctness | 4 | Algorithm correct and edge cases give visible hints. The spec's test vector was changed silently. A ciphertext shorter than 100 is padded with X before decryption, which only triggers a "filled up" warning. |
| Maintainability | 4 | The visualization is 392 lines; the stepper and the grid could be separate components. |

**Evidence**
- `ctoapps/cryptobox/CryptoboxAlgorithm.test.js:13` – the plaintext constant drops the space that is in the spec's test vector, with no comment.
- `ctoapps/cryptobox/CryptoboxVisualization.jsx:387` – decryption appears only as a text hint; it can't be stepped through.
- `ctoapps/cryptobox/CryptoboxVisualization.jsx:216` – `NeutralAlert` without `closable`.
- `ctoapps/cryptobox/CryptoboxComponent.jsx:64` – nested `&&`/`||` expression for `lengthWarning`.
- `ctoapps/cryptobox/CryptoboxAlgorithm.js:187` – `decrypt` pads a short ciphertext with X through `prepareText` instead of reporting an invalid length.
- `ctoapps/cryptobox/CryptoboxVisualization.jsx:219` – stepper and grid (from line 296) are inline in one large component.
