| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | N | By reading: both directions are tested, but the specified moves yield `WUJCKBRUHE` in row 0, not `WUIJKBRUHE`. Reconcile the vector with the spec before merging. |
| Visualization understandable without reading the README | N | The active move is clear, but the grid does not explain that Start shows the prepared input while the text output always shows the final result. |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | Y | |
| Looks right at 375 px and in dark mode | N | The grid scales, but its adjacent shift buttons shrink to about 26 px at 340 px of content width. The icon also uses hard-coded colors. |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | |
| Interface translated | N | The German UI loads and resets to English pangrams. Keep the fixed test vector, but localize the default example. |
| README correct, explains the idea and matches what the app does | N | Both readmes explain the cipher, but omit that editing the input or key returns the grid to Start while the output still shows the final result. |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 4 | The CTO layout patterns are in place, but playback uses an undocumented `undefined`/`null` distinction and a nested ternary. |
| Reuse of existing code | 4 | Reuse the bounded `IntNumberKey` control and `NeutralAlert`’s built-in dismissal. The code-point split is intentional and should not use graphemes. |
| Correctness | 3 | The shifts are reversible and the tests cover input boundaries, but the required vector disagrees with the specified moves and needs to be resolved before merging. |
| Maintainability | 3 | Separate playback controls from the grid, derive track counts from `SIZE`, and add regression tests for the shared hook’s immediate and default paths. |

**Evidence**
- Test vector: `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:21`, `ctoapps/cryptobox/CryptoBoxExample.js:3`, `ctoapps/cryptobox/CryptoBoxAlgorithm.js:46` — row 0 goes from `THEQUICKBR` to `THEQUJCKBR` after `GU`, then ends at `WUJCKBRUHE`.
- Visualization: `ctoapps/cryptobox/CryptoBoxGrid.jsx:243` reports the step and move, but not what Start and End represent; `ctoapps/cryptobox/CryptoBoxComponent.jsx:117` computes output independently of playback.
- Mobile and dark mode: `ctoapps/cryptobox/CryptoBoxGrid.jsx:184` fills each of the 13 tracks defined at `ctoapps/cryptobox/CryptoBoxGrid.jsx:264` with a shift button where applicable; `public/media/ctoappicons/cryptobox.svg:48` hard-codes fill and stroke.
- Translation: `ctoapps/cryptobox/CryptoBoxComponent.jsx:90` and `ctoapps/cryptobox/CryptoBoxComponent.jsx:158` use the same English example for both locales.
- README: `ctoapps/cryptobox/readmes/readme.en.mdx:19` and `ctoapps/cryptobox/readmes/readme.de.mdx:19` omit the edit behavior implemented at `ctoapps/cryptobox/CryptoBoxComponent.jsx:125` and `ctoapps/cryptobox/CryptoBoxComponent.jsx:152`.
- Idiomatic code: `ctoapps/cryptobox/CryptoBoxComponent.jsx:103` uses two different empty playback states to choose between Start and End.
- Reuse: `ctoapps/cryptobox/CryptoBoxComponent.jsx:178` builds a bounded number field; `ctoapps/cryptobox/CryptoBoxGrid.jsx:247` builds its own alert dismissal.
- Correctness: `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:27` expects the ciphertext whose first row conflicts with the rotation at `ctoapps/cryptobox/CryptoBoxAlgorithm.js:46`.
- Maintainability: `ctoapps/cryptobox/CryptoBoxGrid.jsx:205` combines playback controls and grid rendering, with fixed track counts at `ctoapps/cryptobox/CryptoBoxGrid.jsx:265`; `common/features/cto-gui-template/useAlgorithm.js:112` adds the shared execution path without accompanying hook tests.
