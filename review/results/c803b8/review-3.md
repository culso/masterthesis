| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: traced all 10 moves by hand and all 10 rows match. The test drops the spec's space (the spec strings are 101 chars), so it only passes because of that. The decrypt test is included. |
| Visualization understandable without reading the README | N | The key reaches the grid as single characters, so no move is ever applied. The effect jumps the step back to the end on every render, an arrow click breaks the key, the grid shows the raw input in decrypt mode, and row/column labels are hidden on mobile. |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N | Folder layout is fine. Problems: a raw `<button>` with inline styles, `useEffect` depending on an array rebuilt every render (likely exhaustive-deps warning), and `ctoapps.json` rewritten without a trailing newline. |
| Looks right at 375 px and in dark mode | N | Highlights use hard-coded `blue.50`/`blue.600` instead of `colorPalette` tokens. On `base` the row/column IDs are hidden. The top/bottom arrows have fixed widths while the grid cells flex, so they can drift out of line. The raw button ignores the theme. |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | N | The whole of `ctoapps.json` is reformatted, `\u00AD` escapes are replaced by literal characters, and the trailing newline is removed. |
| Interface translated | Y | Nits: German typo "Bewegungformat"; the error shows an empty move `""`; step text shows literal backticks. |
| README correct, explains the idea and matches what the app does | N | DE and EN differ: DE's invalid example is the valid `0L`, EN's is `JF`. "additionally" appears in the German text. "Reset to default" is wrong because the default key is random. The 100-character limit is not mentioned. Rail fence and a broken German Wikipedia link are listed instead of the spec's source. |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 2 | Raw `<button>` instead of `Button` with `FaShuffle` (as in kamasutra). Unused `translations.grid`. Nested ternaries, also with identical branches. Wrong "100-character" comments. The `Array.isArray` key juggling is repeated in two files. |
| Reuse of existing code | 3 | Template, `StringKey`, `KeyOptionCard`, `NeutralAlert` and `VisualizationCollapsible` are reused. But the visualization re-implements the move parser, the shift logic and the grid fill instead of importing them from the algorithm. Also `shuffle(...)[0]` instead of `chooseRandom`, and `split("")` instead of `splitIntoGraphemes`. |
| Correctness | 2 | The cipher is correct for valid keys. Input longer than 100 chars is cut off with no hint. `0U`/`AL` pass validation but do nothing in the algorithm, and the grid treats them as L/U, so grid and output disagree. The random key is created at render time (SSR hydration mismatch). The visualization is broken. Tests are weak: one assertion is always true, and there is no test for input over 100 chars. |
| Maintainability | 2 | `GridVisualization.jsx` is 546 lines. Algorithm logic and `GRID_SIZE` are duplicated. A hand-written 40-entry `MOVES` list and the magic number 65 appear. The key is passed back and forth as grapheme array vs. space-joined string. |

**Evidence**
- `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:4`: plaintext has the spec's space removed; the vector only matches at 100 chars.
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:103`: the grapheme-array key is passed as `keyValue`, so the moves are single characters like `"3"`, `"R"`, `" "`.
- `ctoapps/cryptobox/GridVisualization.jsx:411`: `setStep(moves.length)` runs on every render because `moves` is a new array each time, so Step Back is undone at once.
- `ctoapps/cryptobox/GridVisualization.jsx:453`: `newKey.join(" ")` joins single characters, which breaks the key.
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:107`: the grid always starts from the input, even in decrypt mode.
- `ctoapps/cryptobox/useCryptoBoxKey.jsx:142`: raw `<button>` with inline styles.
- `ctoapps/cryptobox/GridVisualization.jsx:258`: hard-coded `blue.50`/`blue.600` highlight.
- `ctoapps/cryptobox/GridVisualization.jsx:178`: row/column labels hidden on mobile.
- `common/data/ctoapps.json:186`: unrelated entries reformatted and `\u00AD` replaced.
- `ctoapps/cryptobox/useCryptoBoxKey.jsx:25`: typo "Bewegungformat"; line 124 passes `""` as the move.
- `ctoapps/cryptobox/readmes/readme.de.mdx:21`: `0L` given as the invalid example (EN says `JF`); line 45 has the English word "additionally".
- `ctoapps/cryptobox/readmes/readme.en.mdx:29`: "reset to its default value", but the default is random; line 56 links rail fence instead of the spec's source.
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:27`: unused `grid` translation; line 40 wrongly says "100-character".
- `ctoapps/cryptobox/GridVisualization.jsx:58`: `parseMove`/`applyMoveToGrid` copy the algorithm logic.
- `ctoapps/cryptobox/useCryptoBoxKey.jsx:102`: `shuffle(available)[0]` instead of `chooseRandom`.
- `ctoapps/cryptobox/CryptoBoxAlgorithm.js:90`: input beyond 100 chars is silently cut off.
- `ctoapps/cryptobox/useCryptoBoxKey.jsx:75`: the regex accepts `0U`/`AL`; the algorithm ignores them, and `GridVisualization.jsx:85` treats them as L/U.
- `ctoapps/cryptobox/useCryptoBoxKey.jsx:118`: random initial key created at render time.
- `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:29`: `toBeLessThanOrEqual(100)` is always true.
- `ctoapps/cryptobox/useCryptoBoxKey.jsx:30`: hand-written 40-entry `MOVES` list.
