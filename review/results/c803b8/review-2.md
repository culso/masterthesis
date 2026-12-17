| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: I traced all 10 moves by hand and they give the expected ciphertext, and decrypt inverts them. The test removed the space from the spec strings without a comment (as written, both spec strings are 101 chars). |
| Visualization understandable without reading the README | N | The key arrives as an array of single characters, so moves are "3", "R", " " and the grid never changes. Pressing an arrow corrupts the key. The grid always starts from the input, so it doesn't match the output when decrypting. Row/column labels are hidden on mobile. |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N | Folder layout is right. The whole of ctoapps.json was reformatted in a non-Prettier style (`\u00AD` escapes replaced, no final newline). The Random button is a raw `<button>` with inline styles. `border.default` is not a theme token. `useCryptoBoxKey` is missing from `staticHooks` (nit). |
| Looks right at 375 px and in dark mode | N | `blue.50`/`blue.500`/`blue.600` are hard-coded instead of `colorPalette`. The raw button has no dark-mode styling. Top/bottom arrows have a fixed width while cells are flex, so they misalign. Labels are hidden at `base`. Width (max 20rem) fits. |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | N | Every entry in ctoapps.json was reformatted, not just the new one added. |
| Interface translated | Y | Typo "Bewegungformat". The error message always quotes an empty move (""). Literal backticks show up in the step caption. |
| README correct, explains the idea and matches what the app does | N | DE calls `0L` invalid (EN uses `JF`). English word "additionally" in the DE readme. Links point to Rail fence and a non-existent DE page. Missing: truncation after 100 chars, arrows rewriting the key, Reset clearing the key. |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 3 | Names and template use are good. Problems: raw `<button>` instead of `Button`; comments that contradict the code ("reset step to 0", "avoids undoing"); a hard-coded list of 40 moves; nested ternary for opposite direction; default-text comments claim 100 chars (actual 96/93). |
| Reuse of existing code | 3 | Uses the template, `useStringKey`, `KeyOptionCard`, `CustomCard`, `NeutralAlert`, `VisualizationCollapsible`. But it re-implements parse/apply-move in the visualization, uses `shuffle()[0]` instead of `chooseRandom`, `split("")` instead of the grapheme array, no Chakra `Button`, and no `IntNumberKey` for the key length. |
| Correctness | 2 | The core cipher is correct. The visualization is broken (character array taken as moves, arrows corrupt the key, wrong source when decrypting). Input over 100 chars is silently truncated. Moves like `0U`/`AL` pass validation but do nothing. There is no variable key length. `split("")` breaks emoji. Edge-case tests assert almost nothing. |
| Maintainability | 2 | Grid logic is duplicated between the algorithm and the visualization. GridVisualization is about 550 lines with mixed concerns. The key is turned from string to array to string in several places. Magic sizes and the number 65 are repeated. |

**Evidence**
- `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:4`: the test vector was changed (space removed) with no comment.
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:102`: the grapheme array key is passed as `keyValue`, so `moves` (GridVisualization.jsx:400) holds single characters.
- `ctoapps/cryptobox/GridVisualization.jsx:452`: `[...moves.slice(0, step), move].join(" ")` turns the key into "3 R   G U …".
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:107`: the visualization always starts from the input `value`, whatever the direction.
- `ctoapps/cryptobox/GridVisualization.jsx:178`: row/column labels are hidden at `base`.
- `common/data/ctoapps.json:3`: unrelated entries were reformatted and `\u00AD` replaced (line 186).
- `ctoapps/cryptobox/useCryptoBoxKey.jsx:142`: raw `<button>` with inline style instead of Chakra `Button`.
- `ctoapps/cryptobox/GridVisualization.jsx:258`: hard-coded `blue.50`/`blue.600` and the non-token `border.default` (line 257).
- `ctoapps/cryptobox/readmes/readme.de.mdx:21`: `0L` is wrongly called invalid; English "additionally" at line 45.
- `ctoapps/cryptobox/readmes/readme.en.mdx:56`: unrelated Rail fence link.
- `ctoapps/cryptobox/useCryptoBoxKey.jsx:124`: the error always quotes an empty move; typo at line 25.
- `ctoapps/cryptobox/useCryptoBoxKey.jsx:102`: `shuffle(available)[0]` instead of `chooseRandom`; the comment at line 96 doesn't match the logic.
- `ctoapps/cryptobox/CryptoBoxAlgorithm.js:90`: characters after index 100 are silently dropped.
- `ctoapps/cryptobox/CryptoBoxAlgorithm.js:53`: a row move with U/D (or a column move with L/R) is accepted and does nothing.
- `ctoapps/cryptobox/CryptoBoxAlgorithm.js:117`: `split("")` breaks emoji graphemes (same at line 150).
- `ctoapps/cryptobox/CryptoBoxComponent.jsx:59`: key length is fixed at 10, with no option for variable length.
- `ctoapps/cryptobox/CryptoBoxAlgorithm.test.js:29`: the "drops characters" test asserts nothing meaningful.
- `ctoapps/cryptobox/GridVisualization.jsx:58`: `parseMove`/`applyMoveToGrid` duplicate the algorithm file.
