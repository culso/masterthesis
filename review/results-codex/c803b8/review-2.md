| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: both tests use the spec vector. Tracing row 0 through all ten moves gives `THEQUICKBR` → `WUIJKBRUHE`; reversing the moves restores `THEQUICKBR`. |
| Visualization understandable without reading the README | N | The grid treats key characters as moves and applies forward shifts in decrypt mode. The caption points to the next move while the grid highlights the previous one. |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N | The folder layout and Chakra APIs fit. By inspection, the new hook's stable setter is not registered in `staticHooks`, and some JSX wrapping looks unformatted. |
| Looks right at 375 px and in dark mode | N | The column arrows are centered independently of the cells, and mobile hides row and column labels. Highlights use fixed blue shades; the SVG uses fixed fills and strokes. |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | N | Revert the unrelated registry reformatting and keep only the Crypto Box entry. |
| Interface translated | Y | Minor German copy edit: change “Bewegungformat” to “Zugformat.” |
| README correct, explains the idea and matches what the app does | N | German marks valid `0L` invalid and leaves “additionally” untranslated. Both readmes omit truncation, retained padding, and the fact that grid arrows replace the remaining key moves. |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 3 | The main app follows CTO patterns. Use language-keyed initial text, remove unused grid labels and pass-through wrappers, and use the standard Chakra shuffle button. |
| Reuse of existing code | 3 | Good use of the GUI template, key card, and collapsible. Use `chooseRandom` for one draw, a shared number input for key length, and preserve the template's grapheme arrays through to the grid and output. |
| Correctness | 2 | The ASCII vector checks out, but shuffle is fixed at ten moves, `0U` is silently accepted, long input is cut without warning, and empty or short input gets no padding hint. Multi-code-unit graphemes can break round-trips. The grid can disagree with output or crash when the key shrinks; the invalid-character test does not test filtering. |
| Maintainability | 2 | Parsing and move rules are split across three files and already disagree. Share one pure implementation for validation, shifts, and padding; separate grid rendering from replay state. |

**Evidence**
- Visualization — `ctoapps/cryptobox/CryptoBoxComponent.jsx:65`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:102`, `ctoapps/cryptobox/GridVisualization.jsx:400`, `ctoapps/cryptobox/GridVisualization.jsx:437`
- Conventions — `ctoapps/cryptobox/useCryptoBoxKey.jsx:159`, `ctoapps/cryptobox/GridVisualization.jsx:384`
- Mobile and dark mode — `ctoapps/cryptobox/GridVisualization.jsx:161`, `ctoapps/cryptobox/GridVisualization.jsx:178`, `ctoapps/cryptobox/GridVisualization.jsx:213`, `ctoapps/cryptobox/GridVisualization.jsx:257`, `public/media/ctoappicons/cryptobox.svg:51`
- Scope — `common/data/ctoapps.json:3`
- README — `ctoapps/cryptobox/readmes/readme.de.mdx:21`, `ctoapps/cryptobox/readmes/readme.de.mdx:45`, `ctoapps/cryptobox/readmes/readme.en.mdx:11`, `ctoapps/cryptobox/CryptoBoxAlgorithm.js:87`, `ctoapps/cryptobox/GridVisualization.jsx:452`
- Idiomatic code — `ctoapps/cryptobox/CryptoBoxComponent.jsx:27`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:40`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:62`, `ctoapps/cryptobox/useCryptoBoxKey.jsx:142`
- Reuse — `ctoapps/cryptobox/useCryptoBoxKey.jsx:102`, `ctoapps/cryptobox/useCryptoBoxKey.jsx:134`, `ctoapps/cryptobox/CryptoBoxAlgorithm.js:117`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:107`
- Correctness — `ctoapps/cryptobox/CryptoBoxComponent.jsx:59`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:69`, `ctoapps/cryptobox/useCryptoBoxKey.jsx:75`, `ctoapps/cryptobox/CryptoBoxAlgorithm.js:53`, `ctoapps/cryptobox/CryptoBoxAlgorithm.js:87`, `ctoapps/cryptobox/CryptoBoxAlgorithm.js:117`, `ctoapps/cryptobox/GridVisualization.jsx:410`, `ctoapps/cryptobox/GridVisualization.jsx:431`, `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:24`
- Maintainability — `ctoapps/cryptobox/CryptoBoxAlgorithm.js:20`, `ctoapps/cryptobox/useCryptoBoxKey.jsx:75`, `ctoapps/cryptobox/GridVisualization.jsx:58`, `ctoapps/cryptobox/GridVisualization.jsx:130`, `ctoapps/cryptobox/GridVisualization.jsx:417`
