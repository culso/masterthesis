| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: both tests use the exact spec vector. The ten moves produce the expected rows, from `WUIJKBRUHE` to `QQYVOWCTXX`; reversing and inverting the moves restores the plaintext. |
| Visualization understandable without reading the README | N | The move badge and highlight are visible, but nothing explains the grid, stepping, or why arrows only work at the end. Decryption still shows forward moves. |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N | Folder and file names fit. Use the shared `Field` snippet and real buttons for grid arrows. Some JSX wrapping looks doubtful on inspection; lint and Prettier were not run. |
| Looks right at 375 px and in dark mode | N | The grid scales and the stepper wraps, but grid colors bypass semantic tokens and the SVG icon hard-codes its fills and strokes. |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | |
| Interface translated | N | Grid arrows need accessible names in both languages; the German registry label says “Schlussel” instead of “Schlüssel.” |
| README correct, explains the idea and matches what the app does | N | Both 4×4 examples use an invalid column token and omit two ciphertext characters. The READMEs disagree on attribution, overstate security, and omit key generation, grid controls, truncation, and retained padding. |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 3 | Uses the CTO layout, key card, separator, and collapsible. Localize the starting text and errors, add a closable hint, and remove unused strings, props, and the redundant URL-hook call. |
| Reuse of existing code | 3 | Reuses the GUI template and option controls. Use the shared random helpers, keep the template’s grapheme arrays, and use the `Field` snippet and `Tag` for the move badge. |
| Correctness | 2 | The full-grid vector works, but malformed key tokens pass, long inputs truncate silently, and short inputs have no app-level hint. The grid can disagree with output on decryption or after key edits. Round-trip tests pre-pad and check only a prefix; malformed keys, length limits, and Unicode need coverage. |
| Maintainability | 2 | Keep one key state and one move executor for output and playback. Consolidate the duplicated append handlers and grid constants, and split the stepper from cell rendering. |

**Evidence**
- Visualization — `ctoapps/cryptobox/CryptoBoxComponent.jsx:131` always replays forward; `ctoapps/cryptobox/GridVisualization.jsx:189`, `:244`, and `:259` show the controls, raw move code, and end-only gating without a caption.
- Conventions — `ctoapps/cryptobox/CryptoBoxComponent.jsx:8` imports the raw Chakra `Field`; `ctoapps/cryptobox/GridVisualization.jsx:305` uses nested cursor ternaries and attaches clicks to a non-button `Flex`.
- Mobile and dark mode — `ctoapps/cryptobox/GridVisualization.jsx:51`, `:190`, and `:252` show raw palettes, wrapping controls, and fluid width; `public/media/ctoappicons/cryptobox.svg:48` and `:56` hard-code colors.
- Translation — `ctoapps/cryptobox/GridVisualization.jsx:315` and `:355` render unnamed arrow controls; `common/data/ctoapps.json:397` has the German typo.
- README — `ctoapps/cryptobox/readmes/readme.en.mdx:3`, `:31`, `:40`, and `:75` show the conflicting attribution, invalid `1D` token, incomplete ciphertext, and security claim; `ctoapps/cryptobox/readmes/readme.de.mdx:3` credits a different author.
- Idiomatic code — `ctoapps/cryptobox/CryptoBoxComponent.jsx:35`, `:43`, `:82`, and `:99` show the shared default, unused strings, redundant URL read, and inline error translation; `ctoapps/cryptobox/GridVisualization.jsx:43` discards the highlight props.
- Reuse — `ctoapps/cryptobox/CryptoBoxAlgorithm.js:221` uses `Math.random`; `ctoapps/cryptobox/CryptoBoxComponent.jsx:169` rejoins graphemes before grid processing; `ctoapps/cryptobox/GridVisualization.jsx:228` hand-builds the move badge.
- Correctness — `ctoapps/cryptobox/CryptoBoxAlgorithm.js:27`, `:112`, and `:202` show permissive parsing, silent truncation, and short-ciphertext slicing; `ctoapps/cryptobox/CryptoBoxComponent.jsx:98`, `:131`, and `:247` show incomplete validation, forward-only playback, and no step reset on key edit; `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:40` tests pre-padded round trips by prefix.
- Maintainability — `ctoapps/cryptobox/CryptoBoxComponent.jsx:85`, `:105`, `:131`, and `:293` show duplicate key state, independent playback logic, and repeated append handlers; `ctoapps/cryptobox/GridVisualization.jsx:95` and `:187` combine hard-coded grid geometry, stepper, and cell rendering.
