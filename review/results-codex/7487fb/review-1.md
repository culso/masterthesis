| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: both assertions use the spec vector. The shifts give `WUIJKBRUHE` in row 0; reversing and inverting the moves restores `THEQUICKBR`. |
| Visualization understandable without reading the README | N | The current move is shown, but the UI does not explain that output always shows the final grid or that an arrow appends to the full key and skips ahead from an earlier step. |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N | Use the shared Field snippet and FA6 icons. The wrapped imports also look doubtful by inspection; formatting and lint were not run. |
| Looks right at 375 px and in dark mode | N | The grid fits by shrinking the arrow hit areas to roughly 25 px or less. The grid uses semantic colors, but the app icon has fixed fills and strokes. |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | |
| Interface translated | N | Both languages are present, but German prompts use informal forms such as “Gib” and “Überprüfe” instead of formal “Sie”. |
| README correct, explains the idea and matches what the app does | N | Both worked examples are correct, but neither README states the 1–1000 generation range or explains that the 100-cell limit counts Unicode code points. The German README also uses informal address. |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 3 | Naming and translations follow CTO patterns, but the app routes errors through `warning` instead of one merged `error` and omits the usual separator before the visualization. |
| Reuse of existing code | 3 | Reuses the template layout, key card and random helper, but bypasses `useInputValues` and `useAlgorithm` and substitutes custom number validation and code-point splitting for shared helpers. |
| Correctness | 3 | The vector and length checks look sound. Decomposed letters can split across cells, and clicking a grid arrow from an earlier step applies the remaining moves before the new one. Tests cover the pure algorithm, not those UI paths. |
| Maintainability | 3 | The grid is separate, but the main component still owns key editing, validation and playback. It assembles the transform separately from the tested `encrypt` and `decrypt` functions. |

**Evidence**
- Visualization — `ctoapps/cryptobox/CryptoBoxComponent.jsx:138–146,173–176`: output applies the whole sequence, playback applies a prefix, and arrows advance to the new end.
- Conventions — `ctoapps/cryptobox/CryptoBoxComponent.jsx:2,7–10` imports Chakra’s raw Field and wraps the short option-card import; `ctoapps/cryptobox/CryptoBoxGrid.jsx:4–9` imports Lucide icons.
- Mobile and dark mode — `ctoapps/cryptobox/CryptoBoxGrid.jsx:22–27,55–61` lets buttons shrink with the tracks; `public/media/ctoappicons/cryptobox.svg:46–54` hard-codes fills and strokes.
- Interface translation — `ctoapps/cryptobox/CryptoBoxComponent.jsx:64–78`: German errors and playback hints use informal imperatives.
- README — `ctoapps/cryptobox/readmes/readme.en.mdx:54–67` and `ctoapps/cryptobox/readmes/readme.de.mdx:60–76`: both omit the generation bounds and counting rule; the German instructions use “du” and “Gib”.
- Idiomatic code — `ctoapps/cryptobox/CryptoBoxComponent.jsx:124–127,180–187,246–247`: validation is passed as a warning, and the visualization follows without a separator.
- Reuse — `ctoapps/cryptobox/CryptoBoxComponent.jsx:94–108,128–144,215–242`: local state, execution, splitting and numeric validation replace shared helpers.
- Correctness — `ctoapps/cryptobox/CryptoBoxComponent.jsx:165–175` splits input into code points and jumps playback to the appended move; `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:41–46` tests code-point round-tripping but not the displayed cells.
- Maintainability — `ctoapps/cryptobox/CryptoBoxComponent.jsx:111–175` combines validation, playback and key editing and repeats the transform orchestration in `ctoapps/cryptobox/CryptoBoxAlgorithm.js:58–64`.
