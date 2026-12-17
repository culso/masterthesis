| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: the test vector is tested in both directions, plus a round trip with random keys. I traced all 10 moves by hand and got the spec ciphertext. The spec's stray space was dropped (100 chars) without a comment explaining why. |
| Visualization understandable without reading the README | Y | Labelled axes, the current move as a tag with a description, a highlighted line and a live readout. In decrypt mode it shows the encryption of the result, but a hint says so. |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | Y | |
| Looks right at 375 px and in dark mode | Y | |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | Only a justified `staticHooks` entry outside the app |
| Interface translated | Y | |
| README correct, explains the idea and matches what the app does | Y | |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 4 | The hint in the visualization is a NeutralAlert that can't be closed. `describeMove` and `shift` repeat the direction wording. |
| Reuse of existing code | 5 | |
| Correctness | 4 | A ciphertext shorter than 100 chars is padded with X and decrypted to garbage; this deserves a decrypt-specific hint. The test drops the spec's space without explaining it. |
| Maintainability | 4 | The visualization (≈390 lines) puts the stepper and the grid in one component; they could be separate components. `encrypt` and `decrypt` duplicate their setup. |

**Evidence**
- `ctoapps/cryptobox/CryptoboxVisualization.jsx:216`: `<NeutralAlert message={translation.hint} mb={4} />` has no `closable`/`onClose`.
- `ctoapps/cryptobox/CryptoboxVisualization.jsx:56`: `describeMove` and `shift` (line 60) build the same direction text twice per language.
- `ctoapps/cryptobox/CryptoboxAlgorithm.js:224`: `decrypt` pads a short ciphertext with `PAD_CHAR`. The only feedback is the generic "filled up" warning (`CryptoboxComponent.jsx:65`).
- `ctoapps/cryptobox/CryptoboxAlgorithm.test.js:14`: `PLAINTEXT`/`CIPHERTEXT` leave out the space in the spec vector, and no comment explains why.
- `ctoapps/cryptobox/CryptoboxVisualization.jsx:218`: the stepper (218–293) and the grid (295–374) are inline in one component.
- `ctoapps/cryptobox/CryptoboxAlgorithm.js:206`: `encrypt` and `decrypt` (line 220) repeat the key check, the empty-input check and the grid setup.
