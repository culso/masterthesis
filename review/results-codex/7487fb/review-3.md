| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: both assertions use the exact spec vector. The first row ends as `WUIJKBRUHE`; tracing `0R BD` moves a marker from cell 0 to 1 to 11, and `BU 0L` restores it. |
| Visualization understandable without reading the README | N | The move and affected line are visible, but the UI does not explain that the output is always final or that an arrow pressed mid-playback appends to the full key and jumps to the end. |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N | The expected files are present, but the length field bypasses the Chakra snippet and the grid uses Lucide instead of Font Awesome 6. The README table alignment looks off by inspection. |
| Looks right at 375 px and in dark mode | N | The grid scales, but its 13 tracks leave very small touch targets after padding. The registry icon uses hard-coded fills and strokes. |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | |
| Interface translated | N | Both locales are present, but the German errors and playback instructions use informal “du” rather than formal “Sie”. |
| README correct, explains the idea and matches what the app does | N | Both worked examples are correct, but neither README states the 1–1000 generator range or that the grid counts code points. Changing plaintext before pasting does not guarantee a different ciphertext: adding a padding `X` leaves it unchanged. |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 3 | Naming and the collapsible follow CTO patterns; validation uses a custom warning path instead of one merged `useAlgorithm` error, and the visualization lacks the standard separator. |
| Reuse of existing code | 3 | Reuses the GUI, key card, collapsible and random helper, but bypasses `useInputValues`, `useAlgorithm`, `IntNumberKey` and the shared grapheme splitter. |
| Correctness | 3 | The vector and ordinary validation are well covered. Mid-playback arrows skip to the end, and code-point splitting can separate a combining accent from its letter in the grid. Add regression coverage for the UI behavior. |
| Maintainability | 3 | The grid is separate, but the entry component owns key editing, validation and playback. The live output duplicates the tested transformation path, and the length rule is checked in two places. |

**Evidence**
- Visualization — `ctoapps/cryptobox/CryptoBoxComponent.jsx:138–145`, `:173–176`, `:250–253`: full output and partial playback are separate; an arrow appends to the full key and selects the final step.
- Repo conventions — `ctoapps/cryptobox/CryptoBoxComponent.jsx:2`, `:215–228`; `ctoapps/cryptobox/CryptoBoxGrid.jsx:4–9`; `ctoapps/cryptobox/readmes/readme.en.mdx:16–19`.
- Mobile and dark mode — `ctoapps/cryptobox/CryptoBoxGrid.jsx:22–27`, `:52–61`; `public/media/ctoappicons/cryptobox.svg:46–54`.
- Translation — `ctoapps/cryptobox/CryptoBoxComponent.jsx:64–78`: “Verwende”, “Gib” and “du”.
- README — `ctoapps/cryptobox/readmes/readme.en.mdx:56–72`; `ctoapps/cryptobox/readmes/readme.de.mdx:62–82`; `ctoapps/cryptobox/CryptoBoxAlgorithm.js:39`, `:63`, `:75–77`.
- Idiomatic code — `ctoapps/cryptobox/CryptoBoxComponent.jsx:124–127`, `:180–187`, `:245–248`: custom warnings and no separator before the collapsible.
- Reuse — `ctoapps/cryptobox/CryptoBoxComponent.jsx:94–98`, `:138–145`, `:165–168`, `:215–228`: local input state, computation, segmentation and number field.
- Correctness — `ctoapps/cryptobox/CryptoBoxComponent.jsx:173–176`; `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:41–46`: arrows jump to the end, and the Unicode test explicitly expects a decomposed accent to occupy a separate cell.
- Maintainability — `ctoapps/cryptobox/CryptoBoxComponent.jsx:128–145`, `:149–176`; `ctoapps/cryptobox/CryptoBoxAlgorithm.js:58–64`, `:75–77`: the component repeats length validation and transformation orchestration.
