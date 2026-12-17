| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: tracing row 0 through the supplied key gives `WUIJKBRUHE`, as expected. Reversing and inverting the moves restores the grid; both directions are tested. |
| Visualization understandable without reading the README | N | The current move is clear, but the two colors show only origin-row parity. Short ciphertext is padded without fading the padding, and an invalid key still shows a readout. |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N | By inspection, the option fields bypass the installed `Field` snippet, and the visualization import looks unformatted. Lint and Prettier were not run. |
| Looks right at 375 px and in dark mode | N | The grid has its own horizontal scroll area and uses semantic tokens, but the registry SVG hard-codes its fills and strokes. |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | |
| Interface translated | Y | |
| README correct, explains the idea and matches what the app does | N | Both READMEs omit random-key generation and the strict key syntax. Unchanged letter frequencies do not establish that a transposition cipher was used. |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 4 | The card and visualization follow CTO patterns, but the entry component mixes key validation, randomization, shift editing, and rendering. Extract `useCryptoboxKey`. |
| Reuse of existing code | 4 | Reuses the GUI template, key controls, and random helpers. Use the shared `Field` snippet for labels, hints, and validation. |
| Correctness | 3 | The permutation is reversible, but joined graphemes can re-segment on re-entry and break text round-trips. Add regressions for this and empty input. |
| Maintainability | 3 | Split the visualization into a grid and stepper, derive the outer grid dimensions from `GRID_SIZE`, and avoid validating and then parsing the same tokens again. |

**Evidence**

- Visualization: `ctoapps/cryptobox/CryptoboxVisualization.jsx:46`, `:266`, `:280`, `:430` — the legend overstates the colors, fading is encryption-only, and the readout is unconditional.
- Conventions: `ctoapps/cryptobox/CryptoboxComponent.jsx:6`, `:175`; `ctoapps/cryptobox/CryptoboxVisualization.jsx:4` — direct Chakra `Field` and a short import expanded over several lines.
- Mobile and dark mode: `public/media/ctoappicons/cryptobox.svg:48`, `:56` — fixed background and stroke colors.
- README: `ctoapps/cryptobox/readmes/readme.en.mdx:13`, `:76`; `ctoapps/cryptobox/readmes/readme.de.mdx:13`, `:76`; `ctoapps/cryptobox/CryptoboxComponent.jsx:83`, `:197` — strict notation and random-key controls are undocumented, and both security sections overstate what frequencies show.
- Idiomatic code: `ctoapps/cryptobox/CryptoboxComponent.jsx:102`, `:120`, `:138`, `:172` — key state, validation, editing, and card markup live in the entry component.
- Reuse: `ctoapps/cryptobox/CryptoboxComponent.jsx:175`, `:193` — both fields assemble labels directly rather than using the shared snippet.
- Correctness: `ctoapps/cryptobox/CryptoboxAlgorithm.js:123`, `:138`; `ctoapps/cryptobox/CryptoboxAlgorithm.test.js:130`, `:148` — `0R` can put a letter before a standalone combining mark, merging two cells when the ciphertext is re-entered; the tests use pre-split arrays and omit empty text.
- Maintainability: `ctoapps/cryptobox/CryptoboxVisualization.jsx:192`, `:324`, `:420`; `ctoapps/cryptobox/CryptoboxAlgorithm.js:67`, `:77` — grid and stepper share one large component, the grid repeats `13`, and parsing walks the tokens twice.
