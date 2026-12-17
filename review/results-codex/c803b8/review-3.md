| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: both directions are tested. Tracing the moves gives first row `WUIJKBRUHE`; applying the opposite shifts in reverse order restores `THEQUICKBR`. |
| Visualization understandable without reading the README | N | Replays key graphemes instead of move tokens and ignores decryption direction. The caption points to the next move while the grid highlights the previous one. |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N | Structure and Chakra v3 usage look right. By inspection, register the custom hook’s stable setter in `staticHooks` and verify the shuffle callback’s dependencies. |
| Looks right at 375 px and in dark mode | N | Column arrows and cells use different sizing rules, so they can drift on narrow screens. Highlights and the SVG icon use fixed colors. |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | N | Revert the registry-wide reformatting; keep only the Crypto Box entry. |
| Interface translated | Y | |
| README correct, explains the idea and matches what the app does | N | German lists `0L` as both valid and invalid. Both omit silent truncation, ciphertext padding, and how grid arrows replace the remaining key moves. |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 3 | Good template structure and intro alert. Use language-keyed defaults, remove unused strings and pass-through handlers, and use a Chakra button for shuffle. |
| Reuse of existing code | 3 | Reuses the GUI template and key card. Use `chooseRandom`, a shared responsive reset for the grid, and preserve the template’s grapheme array. |
| Correctness | 2 | Valid ASCII vector works. Length handling is silent, wrong-axis moves pass validation, shortening a key can crash replay, and shuffle is fixed at ten moves. The invalid-character test does not verify filtering. |
| Maintainability | 2 | Move parsing, shifts, and padding are duplicated and already disagree. Share one pure cipher implementation and separate grid rendering from replay controls. |

**Evidence**
- Visualization: `ctoapps/cryptobox/CryptoBoxComponent.jsx:102` passes key graphemes and raw input without direction; `ctoapps/cryptobox/GridVisualization.jsx:400` treats array entries as moves, and lines 363 and 439 refer to different moves.
- Conventions: `ctoapps/cryptobox/useCryptoBoxKey.jsx:134` captures `setKey` without listing it as a dependency; line 159 exposes the setter through the new hook.
- Mobile and dark mode: `ctoapps/cryptobox/GridVisualization.jsx:161` uses a fixed-width arrow strip above flex-sized cells at line 249; line 258 and `public/media/ctoappicons/cryptobox.svg:51` use fixed colors.
- Scope: `common/data/ctoapps.json:3` reformats the unrelated Modern encryption category before the new entry at line 527.
- README: `ctoapps/cryptobox/readmes/readme.de.mdx:19` and line 21 contradict each other; `ctoapps/cryptobox/readmes/readme.en.mdx:11` and line 45 omit behaviors implemented in `ctoapps/cryptobox/CryptoBoxAlgorithm.js:87` and `ctoapps/cryptobox/GridVisualization.jsx:448`.
- Idiomatic code: `ctoapps/cryptobox/CryptoBoxComponent.jsx:27` has an unused label, line 54 selects separate default constants, and line 62 wraps the algorithm unnecessarily; `ctoapps/cryptobox/useCryptoBoxKey.jsx:142` styles a native button inline.
- Reuse: `ctoapps/cryptobox/useCryptoBoxKey.jsx:102` shuffles an entire list to select one item; `ctoapps/cryptobox/GridVisualization.jsx:539` uses a plain reset button; `ctoapps/cryptobox/CryptoBoxAlgorithm.js:117` splits the result into UTF-16 code units.
- Correctness: `ctoapps/cryptobox/CryptoBoxAlgorithm.js:87` pads or truncates without a hint; `ctoapps/cryptobox/useCryptoBoxKey.jsx:75` accepts `0U`, and line 135 uses the fixed length supplied at `ctoapps/cryptobox/CryptoBoxComponent.jsx:59`; `ctoapps/cryptobox/GridVisualization.jsx:430` can read past a shortened key before the effect updates `step`; `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:29` only checks output length.
- Maintainability: `ctoapps/cryptobox/GridVisualization.jsx:58` and line 417 duplicate parsing, shifting, and padding from `ctoapps/cryptobox/CryptoBoxAlgorithm.js:20`, line 50, and line 87.
