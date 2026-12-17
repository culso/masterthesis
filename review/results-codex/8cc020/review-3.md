| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: row 0 starts as `THEQUICKBR`, ends as `WUIJKBRUHE` as expected, and reversing and inverting the moves restores it. Both directions are tested. |
| Visualization understandable without reading the README | N | The legend claims color identifies the original row, but it only shows even/odd. Shift arrows edit the end of the sequence even when an earlier step is displayed; say so in the UI. |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N | By inspection, the folder structure and Chakra version match, but the options use raw Chakra fields instead of the repository’s `Field` snippet. |
| Looks right at 375 px and in dark mode | N | The grid has a local scroll container and uses semantic tokens, but the registry SVG uses hard-coded fills and strokes. |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | |
| Interface translated | Y | |
| README correct, explains the idea and matches what the app does | N | Both READMEs omit random-key generation (1–50 moves, default 10) and fail to specify that key tokens require exactly one space between them. |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 3 | The app shell follows CTO patterns, but key state, validation, randomization and options markup should move into a dedicated key hook or component. |
| Reuse of existing code | 4 | Reuses the GUI template, key controls, cards and random helpers; use the shared `Field` snippet for labels, hints and errors. |
| Correctness | 3 | The permutation is correct, but copying ciphertext back can merge graphemes and break round-tripping. Tests miss that text boundary and the empty-input case. |
| Maintainability | 3 | Split the visualization into grid and step controls, derive its layout from `GRID_SIZE`, and avoid reparsing the key just to label inverse moves. |

**Evidence**
- Visualization — `ctoapps/cryptobox/CryptoboxVisualization.jsx:280`, `ctoapps/cryptobox/CryptoboxVisualization.jsx:170`, `ctoapps/cryptobox/CryptoboxComponent.jsx:138`: colors repeat every two rows, and a shift edits the full key and jumps to the end.
- Conventions — `ctoapps/cryptobox/CryptoboxComponent.jsx:175`, `ctoapps/monoalpha/useMonoalphaKey.jsx:288`: Crypto Box uses raw `Field.Root` where the comparable key UI uses the shared snippet.
- Mobile and dark mode — `ctoapps/cryptobox/CryptoboxVisualization.jsx:417`, `public/media/ctoappicons/cryptobox.svg:56`: the grid scrolls locally, but the icon fixes its stroke to black.
- README — `ctoapps/cryptobox/readmes/readme.en.mdx:13`, `ctoapps/cryptobox/readmes/readme.de.mdx:13`, `ctoapps/cryptobox/CryptoboxComponent.jsx:84`: both key sections omit the strict separator rule and the random-key setting.
- Idiomatic code — `ctoapps/cryptobox/CryptoboxComponent.jsx:101`, `ctoapps/cryptobox/CryptoboxComponent.jsx:172`: the entry component owns both key behavior and the full options form.
- Reuse — `ctoapps/cryptobox/CryptoboxComponent.jsx:6`, `ctoapps/cryptobox/CryptoboxComponent.jsx:175`: the options use raw Chakra fields rather than the shared snippet.
- Correctness — `ctoapps/cryptobox/CryptoboxAlgorithm.js:108`, `ctoapps/cryptobox/CryptoboxComponent.jsx:95`, `ctoapps/cryptobox/CryptoboxAlgorithm.test.js:130`: `0R` can put a letter before a standalone leading combining mark, so re-entering the ciphertext merges two cells into one grapheme; the length tests also omit empty input.
- Maintainability — `ctoapps/cryptobox/CryptoboxVisualization.jsx:165`, `ctoapps/cryptobox/CryptoboxVisualization.jsx:196`, `ctoapps/cryptobox/CryptoboxVisualization.jsx:324`, `ctoapps/cryptobox/CryptoboxVisualization.jsx:420`: one component splits the key again, builds the grid, renders the step controls and hard-codes the layout size.
