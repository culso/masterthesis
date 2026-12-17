| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: both tests use the spec vector. The first row goes from `THEQUICKBR` to `WUIJKBRUHE`; reversing and inverting the moves restores it. |
| Visualization understandable without reading the README | N | The grid treats key characters as moves and ignores decryption mode. The caption says “Apply Next” even when replay is complete. |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N | Folder structure and Chakra APIs match. By inspection, the shuffle button bypasses Chakra, formatting looks inconsistent, and the new hook’s setter lacks a `staticHooks` entry. |
| Looks right at 375 px and in dark mode | N | The fixed-width arrow strips don’t share tracks with the fluid grid, mobile hides the row and column labels, and highlights and the icon use fixed colors. |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | N | The registry diff reformats unrelated entries. Keep only the Crypto Box addition. |
| Interface translated | Y | Minor German typo: “Bewegungformat” should be “Bewegungsformat.” |
| README correct, explains the idea and matches what the app does | N | German calls `0L` both valid and invalid and contains “additionally.” Both versions omit truncation, retained padding, and how grid edits replace the remaining key moves. |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 3 | The app follows the template layout and alert patterns. Use language-keyed defaults, remove unused captions and pass-through handlers, and merge input and key errors. |
| Reuse of existing code | 3 | The app uses the shared template and key card. Use a shared responsive button and `chooseRandom` for shuffle, and preserve the template’s grapheme arrays end to end. |
| Correctness | 2 | The ASCII vector checks out, but replay diverges, wrong-axis moves pass validation, length handling is silent, and random generation is fixed at 10 moves. Edge-case tests miss these failures. |
| Maintainability | 2 | The 546-line visualization duplicates grid and move logic, and key validation defines a third grammar. Share one parser and grid engine, and separate replay state from rendering. |

**Evidence**
- Visualization — `ctoapps/cryptobox/CryptoBoxComponent.jsx:101` passes the character-array key and raw input without direction; `ctoapps/cryptobox/GridVisualization.jsx:400` takes that array as moves, and `ctoapps/cryptobox/GridVisualization.jsx:361` labels the final state “Apply Next.”
- Conventions — `ctoapps/cryptobox/useCryptoBoxKey.jsx:142` uses an inline-styled native button and `ctoapps/cryptobox/useCryptoBoxKey.jsx:159` exposes `setKey` without a corresponding config change; `ctoapps/cryptobox/GridVisualization.jsx:384` has a short signature split across several lines.
- Mobile and dark mode — `ctoapps/cryptobox/GridVisualization.jsx:161` uses fixed-width arrow tracks, `ctoapps/cryptobox/GridVisualization.jsx:178` hides column labels, and `ctoapps/cryptobox/GridVisualization.jsx:224` sizes the cells independently; `ctoapps/cryptobox/GridVisualization.jsx:257` and `public/media/ctoappicons/cryptobox.svg:51` use fixed colors.
- Scope — `common/data/ctoapps.json:10` expands the unrelated RSA title; the new entry starts at `common/data/ctoapps.json:527`.
- README — `ctoapps/cryptobox/readmes/readme.de.mdx:19` and `ctoapps/cryptobox/readmes/readme.de.mdx:21` contradict each other; `ctoapps/cryptobox/readmes/readme.de.mdx:45` contains English; compare `ctoapps/cryptobox/readmes/readme.en.mdx:11` and `ctoapps/cryptobox/readmes/readme.en.mdx:45` with `ctoapps/cryptobox/CryptoBoxAlgorithm.js:87` and `ctoapps/cryptobox/GridVisualization.jsx:452`.
- Idiomatic code — `ctoapps/cryptobox/CryptoBoxComponent.jsx:27` defines an unused caption; `ctoapps/cryptobox/CryptoBoxComponent.jsx:40` uses separate default constants, and `ctoapps/cryptobox/CryptoBoxComponent.jsx:62` wraps the algorithms and passes only `keyError`.
- Reuse — `ctoapps/cryptobox/useCryptoBoxKey.jsx:102` shuffles a list to pick one item and `ctoapps/cryptobox/useCryptoBoxKey.jsx:142` hand-styles the button; `ctoapps/cryptobox/CryptoBoxAlgorithm.js:117` splits output into UTF-16 units rather than returning the existing grapheme cells.
- Correctness — `ctoapps/cryptobox/useCryptoBoxKey.jsx:75` accepts `0U` and `AL`, `ctoapps/cryptobox/CryptoBoxComponent.jsx:59` fixes shuffle length, and `ctoapps/cryptobox/CryptoBoxAlgorithm.js:89` pads or truncates without a hint; `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:24` claims to test filtering but only checks length.
- Maintainability — `ctoapps/cryptobox/GridVisualization.jsx:58` and `ctoapps/cryptobox/GridVisualization.jsx:76` duplicate the parser and shifts in `ctoapps/cryptobox/CryptoBoxAlgorithm.js:20` and `ctoapps/cryptobox/CryptoBoxAlgorithm.js:50`; `ctoapps/cryptobox/useCryptoBoxKey.jsx:75` adds a separate validator.
