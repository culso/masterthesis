| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: Both directions use the spec vector. Tracing row 0 gives `THEQUICKBR` → `WUIJKBRUHE`; reversing and inverting the moves restores it. |
| Visualization understandable without reading the README | N | The active move is visible, but the grid never explains that Start shows the prepared input and End matches the output for a valid key. |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N | By reading: The layout matches other apps, but the bounded move count bypasses the standard CTO number control. |
| Looks right at 375 px and in dark mode | N | The grid scales and uses semantic colors, but the SVG icon hard-codes its fill and stroke. |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | |
| Interface translated | N | The controls are bilingual, but German still starts with and resets to the English pangram. Keep the spec vector in the tests and localize the UI example. |
| README correct, explains the idea and matches what the app does | N | Both readmes say the grid opens at the final step, but editing the input or key before opening it leaves playback at step 0. |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 4 | The main CTO patterns are in place. Name the playback states rather than relying on `undefined` versus `null` to distinguish initial load from edits. |
| Reuse of existing code | 4 | Reuse the bounded number control and `NeutralAlert`’s built-in dismissal instead of wiring both by hand. |
| Correctness | 3 | The vector and algorithm edge cases are covered. An invalid key still shows a normal-looking “Step 0 of 0” despite having no result, and grid edits and output synchronization lack regression tests. |
| Maintainability | 3 | Separate key editing and playback controls from grid rendering, derive the layout dimensions from `SIZE`, and avoid parsing and preparing the same input twice. |

**Evidence**
- Visualization — `ctoapps/cryptobox/CryptoBoxGrid.jsx:243`, `ctoapps/cryptobox/CryptoBoxGrid.jsx:49`
- Repo conventions — `ctoapps/cryptobox/CryptoBoxComponent.jsx:178`
- Mobile and dark mode — `public/media/ctoappicons/cryptobox.svg:48`, `public/media/ctoappicons/cryptobox.svg:55`
- Translation — `ctoapps/cryptobox/CryptoBoxComponent.jsx:90`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:158`, `ctoapps/cryptobox/CryptoBoxExample.js:2`
- README — `ctoapps/cryptobox/readmes/readme.en.mdx:19`, `ctoapps/cryptobox/readmes/readme.de.mdx:19`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:103`
- Idiomatic code — `ctoapps/cryptobox/CryptoBoxComponent.jsx:103`
- Reuse — `ctoapps/cryptobox/CryptoBoxComponent.jsx:183`, `ctoapps/cryptobox/CryptoBoxGrid.jsx:247`
- Correctness — `ctoapps/cryptobox/CryptoBoxComponent.jsx:95`, `ctoapps/cryptobox/CryptoBoxGrid.jsx:243`, `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:20`
- Maintainability — `ctoapps/cryptobox/CryptoBoxComponent.jsx:93`, `ctoapps/cryptobox/CryptoBoxAlgorithm.js:61`, `ctoapps/cryptobox/CryptoBoxGrid.jsx:205`, `ctoapps/cryptobox/CryptoBoxGrid.jsx:264`
