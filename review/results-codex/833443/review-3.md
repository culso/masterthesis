| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: Both tests use the exact spec vector. Tracing all 10 moves gives the expected ciphertext, starting `WUIJKBRUHE`; reversing the order and direction undoes each shift. |
| Visualization understandable without reading the README | N | The badge and highlight identify the move, but no caption explains the grid, stepping, or why the arrows only work at the end. The grid replays encryption moves even in decrypt mode. |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N | Folder structure matches. By inspection, use the shared Field snippet and real buttons for grid arrows; the wrapped arrays and ternaries also look doubtful for Prettier. |
| Looks right at 375 px and in dark mode | N | The grid scales and the stepper wraps, but 13 columns leave narrow touch targets at 375 px. The grid and icon use fixed colors rather than semantic tokens. |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | |
| Interface translated | N | The German UI starts with the English sample, the registry says `Schlussel`, and the shift arrows lack accessible names in both languages. |
| README correct, explains the idea and matches what the app does | N | Both examples use invalid `1D` syntax and drop two cells from the ciphertext. The author credits differ; neither README explains random keys, stepping, or truncation, and both overstate security. |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 3 | Uses the standard key card, separator, and collapsible, but duplicates key state and leaves unused translations, highlight props, and a direction helper. |
| Reuse of existing code | 3 | Reuses the GUI template, key card, and select. Use shared random helpers and the Field snippet, keep the template’s grapheme arrays, and check `CarouselStepper` before maintaining custom navigation. |
| Correctness | 2 | The vector works, but malformed key tokens pass, input can be silently cut or padded, and key edits can leave the step out of range. The decrypt grid disagrees with the output, and the round-trip tests pre-pad and compare only a prefix. |
| Maintainability | 2 | Use one key state and one move sequence for output and playback. Split the stepper from grid rendering and centralize grid dimensions and generation limits. |

**Evidence**
- Visualization — `ctoapps/cryptobox/GridVisualization.jsx:189`, `ctoapps/cryptobox/GridVisualization.jsx:259`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:131`: The stepper shows a count and raw move code; arrows are end-only and replay always applies forward moves.
- Conventions — `ctoapps/cryptobox/CryptoBoxComponent.jsx:8`, `ctoapps/cryptobox/GridVisualization.jsx:295`, `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:172`: Raw Chakra Field import, click-only Flex cells, and vertically expanded short arrays.
- Mobile and dark mode — `ctoapps/cryptobox/GridVisualization.jsx:51`, `ctoapps/cryptobox/GridVisualization.jsx:250`, `public/media/ctoappicons/cryptobox.svg:56`: Explicit palette pairs, 13 cells across the available width, and a hard-coded icon stroke.
- Translation — `ctoapps/cryptobox/CryptoBoxComponent.jsx:36`, `common/data/ctoapps.json:397`, `ctoapps/cryptobox/GridVisualization.jsx:315`: Shared English default, misspelled German label, and unnamed arrow controls.
- README — `ctoapps/cryptobox/readmes/readme.en.mdx:3`, `ctoapps/cryptobox/readmes/readme.de.mdx:3`, `ctoapps/cryptobox/readmes/readme.en.mdx:31`, `ctoapps/cryptobox/readmes/readme.de.mdx:31`, `ctoapps/cryptobox/readmes/readme.en.mdx:75`, `ctoapps/cryptobox/CryptoBoxAlgorithm.js:112`: Conflicting credits, a 16-cell grid that reads `HXLLOEORXWDXXLXX`, an unsupported security claim, and an undocumented input cap.
- Idiomatic code — `ctoapps/cryptobox/CryptoBoxComponent.jsx:41`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:85`, `ctoapps/cryptobox/GridVisualization.jsx:43`, `ctoapps/cryptobox/CryptoBoxAlgorithm.js:243`: Unused strings, parallel key hooks, ignored highlight props, and an unused inverse-direction helper.
- Reuse — `ctoapps/cryptobox/CryptoBoxAlgorithm.js:221`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:168`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:241`, `ctoapps/cryptobox/GridVisualization.jsx:189`: Manual random sampling, grapheme arrays joined before grid filling, raw Field markup, and custom navigation.
- Correctness — `ctoapps/cryptobox/CryptoBoxAlgorithm.js:26`, `ctoapps/cryptobox/CryptoBoxAlgorithm.js:112`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:98`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:131`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:247`, `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:58`: Partial keys pass validation, grid filling caps or pads input, replay ignores direction, key edits leave the step untouched, and tests mask padding behavior.
- Maintainability — `ctoapps/cryptobox/CryptoBoxComponent.jsx:293`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:213`, `ctoapps/cryptobox/GridVisualization.jsx:100`, `ctoapps/cryptobox/GridVisualization.jsx:189`, `ctoapps/cryptobox/CryptoBoxAlgorithm.js:212`: Duplicated append handlers and generation bounds, with hard-coded grid geometry and stepper rendering in the same component.
