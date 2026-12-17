| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: Both spec assertions are present. Tracing row 0 gives `WUIJKBRUHE`; reversing the moves and their directions restores the starting grid. |
| Visualization understandable without reading the README | N | The legend claims color identifies the source row, but it only shows odd/even. Arrows edit the full key and jump to the end even when viewing an earlier step. |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N | By inspection, the folder and Chakra v3 patterns fit, but the options use raw Chakra Field instead of the installed Field snippet. |
| Looks right at 375 px and in dark mode | N | The grid has local horizontal scrolling and semantic colors, but the registry SVG hard-codes its fills and strokes. |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | |
| Interface translated | Y | |
| README correct, explains the idea and matches what the app does | N | Both readmes omit random-key generation (1–50 moves, default 10) and do not spell out the single-space rule. |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 3 | The template and layout follow CTO patterns. Move key handling into a focused hook and avoid revalidating the key in the shift handler. |
| Reuse of existing code | 4 | Reuses the GUI template, key controls, cards, and random helpers; use the shared Field snippet for labels and errors. |
| Correctness | 3 | The fixed-grid permutation round-trips, but joined ciphertext can merge graphemes on re-entry. Add regressions for that case and empty input. |
| Maintainability | 3 | The algorithm is separate, but the visualization combines step state, controls, and grid rendering. Split the controls and grid, and derive the outer tracks from `GRID_SIZE`. |

**Evidence**
- Visualization — `ctoapps/cryptobox/CryptoboxVisualization.jsx:47`, `:174`, `:280`; `ctoapps/cryptobox/CryptoboxComponent.jsx:143` — two repeating colors encode row parity, and an arrow edits the full key before the step resets to the end.
- Repo conventions — `ctoapps/cryptobox/CryptoboxComponent.jsx:6`, `:175` — imports and renders raw Chakra Field.
- Mobile and dark mode — `public/media/ctoappicons/cryptobox.svg:48`, `:56` — the icon uses fixed hex fills and strokes.
- README — `ctoapps/cryptobox/readmes/readme.en.mdx:13`, `ctoapps/cryptobox/readmes/readme.de.mdx:13`, `ctoapps/cryptobox/CryptoboxComponent.jsx:84` — both docs omit the strict separator rule and random-key settings.
- Idiomatic code — `ctoapps/cryptobox/CryptoboxComponent.jsx:114`, `:140` — the entry component manages the key and validates it again on a shift.
- Reuse — `ctoapps/cryptobox/CryptoboxComponent.jsx:175` — field labels and help are assembled directly instead of using the shared snippet.
- Correctness — `ctoapps/cryptobox/CryptoboxVisualization.jsx:299`, `ctoapps/cryptobox/CryptoboxAlgorithm.test.js:130` — joining drops cell boundaries: `0L` can move a standalone leading combining mark after a letter, where it merges on re-entry. The text-edge tests do not cover this or empty text.
- Maintainability — `ctoapps/cryptobox/CryptoboxVisualization.jsx:170`, `:196`, `:324`, `:420` — one component owns step state, grid rendering, playback controls, and hard-coded track counts.
