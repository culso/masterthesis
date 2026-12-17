| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: Both assertions use the spec vector. Row 0 ends as `WUIJKBRUHE`; `BU 0L` also undoes the intersecting `0R BD` test. |
| Visualization understandable without reading the README | N | The move is visible, but the caption does not explain that the output is already final while the grid shows an intermediate step. |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N | Structure and Chakra v3 APIs look right by reading; use the installed `Field` snippet and `react-icons/fa6`. |
| Looks right at 375 px and in dark mode | N | The grid fits by shrinking its arrow targets; give them more touch space. The app icon uses hard-coded fills and strokes. |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | |
| Interface translated | N | Both languages are present, but the German prompts use informal commands and `du` instead of formal `Sie`. |
| README correct, explains the idea and matches what the app does | N | The worked example is correct; both readmes omit the 1–1,000 random-key range and the code-point counting rule. |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 3 | Naming and cards fit CTO, but merge errors through `useAlgorithm` and add the standard separator before playback. |
| Reuse of existing code | 2 | Reuses the layout, key card, and randomness, but bypasses the input and algorithm hooks, bounded integer control, and grapheme helper. |
| Correctness | 3 | The vector and invalid-input tests are solid, but a decomposed umlaut can split across cells without a hint, and the grid matches the output only at the last step. |
| Maintainability | 3 | Extract key controls and playback from the 306-line component; share the transformation pipeline between the UI and the tested API. |

**Evidence**
- Visualization — `ctoapps/cryptobox/CryptoBoxComponent.jsx:138` computes final output separately from the grid’s move prefix; `ctoapps/cryptobox/CryptoBoxComponent.jsx:250` reports the step without explaining that distinction.
- Conventions — `ctoapps/cryptobox/CryptoBoxComponent.jsx:2` imports `Field` directly from Chakra; `ctoapps/cryptobox/CryptoBoxGrid.jsx:9` imports Lucide icons.
- Mobile and dark mode — `ctoapps/cryptobox/CryptoBoxGrid.jsx:22` removes minimum button dimensions, and `ctoapps/cryptobox/CryptoBoxGrid.jsx:55` divides the width into 13 tracks; `public/media/ctoappicons/cryptobox.svg:48` and `public/media/ctoappicons/cryptobox.svg:54` hard-code colors.
- Translation — `ctoapps/cryptobox/CryptoBoxComponent.jsx:65` uses “Verwende” and `ctoapps/cryptobox/CryptoBoxComponent.jsx:78` uses “du.”
- README — `ctoapps/cryptobox/readmes/readme.en.mdx:56` and `ctoapps/cryptobox/readmes/readme.de.mdx:62` give only the default length; `ctoapps/cryptobox/CryptoBoxAlgorithm.js:63` and `ctoapps/cryptobox/CryptoBoxAlgorithm.js:76` define the counting rule and bounds.
- Idiomatic code — `ctoapps/cryptobox/CryptoBoxComponent.jsx:124` handles errors as a local warning, and `ctoapps/cryptobox/CryptoBoxComponent.jsx:247` starts the visualization without a separator.
- Reuse — `ctoapps/cryptobox/CryptoBoxComponent.jsx:94` owns input state, `ctoapps/cryptobox/CryptoBoxComponent.jsx:138` computes output locally, `ctoapps/cryptobox/CryptoBoxComponent.jsx:165` re-splits input, and `ctoapps/cryptobox/CryptoBoxComponent.jsx:215` builds a bounded number field.
- Correctness — `ctoapps/cryptobox/CryptoBoxComponent.jsx:167` separates combining marks into their own cells; `ctoapps/cryptobox/CryptoBoxComponent.jsx:138` and `ctoapps/cryptobox/CryptoBoxComponent.jsx:142` render the full result and a move prefix, respectively.
- Maintainability — `ctoapps/cryptobox/CryptoBoxComponent.jsx:189` and `ctoapps/cryptobox/CryptoBoxComponent.jsx:247` keep key controls and playback in the entry component; `ctoapps/cryptobox/CryptoBoxComponent.jsx:134` repeats orchestration from `ctoapps/cryptobox/CryptoBoxAlgorithm.js:58`.
