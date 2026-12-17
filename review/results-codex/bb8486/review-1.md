| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: the supplied vector is tested both ways. Tracing the shifts gives `WUIJKBRUHE` for row 0; reversing and inverting them restores `THEQUICKBR`. |
| Visualization understandable without reading the README | N | The current move is clear and a valid final grid matches the output. Label the starting grid and explain why it remains visible when an invalid key prevents a result. |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | Y | By inspection, the layout, imports and Chakra APIs match neighboring apps; Prettier and ESLint were not run. |
| Looks right at 375 px and in dark mode | N | The grid scales and uses semantic tokens, but the registry icon hard-codes its fill and stroke colors. |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | The shared hook change is an opt-in that keeps the grid and output in sync; no dependencies were added. |
| Interface translated | N | The German interface uses the English pangram fixture for its initial text and reset example. |
| README correct, explains the idea and matches what the app does | N | Both readmes say the grid opens at the final step but omit that editing the input or key sends playback back to Start while output still shows the full result. |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 4 | The main component follows CTO patterns, but the `undefined` versus `null` playback states need clearer names or a short comment. |
| Reuse of existing code | 4 | Good use of the GUI template and shared randomness. Use `IntNumberKey` for the bounded move count and `NeutralAlert`’s built-in dismissal. |
| Correctness | 4 | The vector and core edge cases are covered. Add integration coverage for error recovery and final-grid/output agreement after edits and direction changes. |
| Maintainability | 3 | Separate playback controls from grid rendering, derive layout dimensions from `SIZE`, and share input preparation and key parsing between output and playback. |

**Evidence**
- Visualization — `ctoapps/cryptobox/CryptoBoxGrid.jsx:180`, `ctoapps/cryptobox/CryptoBoxGrid.jsx:243`: the grid renders prepared input at step zero, but the status only gives a step count.
- 375 px and dark mode — `public/media/ctoappicons/cryptobox.svg:48`, `public/media/ctoappicons/cryptobox.svg:55`: fixed green fill and black stroke.
- Interface translated — `ctoapps/cryptobox/CryptoBoxComponent.jsx:90`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:158`, `ctoapps/cryptobox/CryptoBoxExample.js:2`: both locales initialize and reset to the same English fixture.
- README — `ctoapps/cryptobox/readmes/readme.en.mdx:19`, `ctoapps/cryptobox/readmes/readme.de.mdx:19`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:103`: neither readme describes the step-zero fallback after edits.
- Idiomatic code — `ctoapps/cryptobox/CryptoBoxComponent.jsx:103`: `undefined` means show the final step; `null` means return to Start.
- Reuse — `ctoapps/cryptobox/CryptoBoxComponent.jsx:178`, `ctoapps/cryptobox/CryptoBoxGrid.jsx:247`: custom bounded input and dismiss button duplicate shared controls.
- Correctness — `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:20`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:117`: the suite exercises pure functions, not the synchronous output and playback wiring.
- Maintainability — `ctoapps/cryptobox/CryptoBoxGrid.jsx:205`, `ctoapps/cryptobox/CryptoBoxGrid.jsx:264`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:95`, `ctoapps/cryptobox/CryptoBoxAlgorithm.js:61`: controls and fixed geometry share a component, and the two paths prepare the same inputs separately.
