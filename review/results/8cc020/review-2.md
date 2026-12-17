| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: traced all 10 moves for rows 0, 4, 8 and 9 and they match the ciphertext. Decryption inverts and reverses the moves. The spec's stray space ("BLACK QUARTZ") was dropped from the test without a comment |
| Visualization understandable without reading the README | Y | |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | Y | Nit: outer `Field.Root`/`Field.Label` wraps `StringKey`/`IntNumberKey`, which have their own `Field.Root`, so the label isn't tied to the input |
| Looks right at 375 px and in dark mode | Y | Nit: `2xs` shift buttons are small touch targets |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | |
| Interface translated | Y | Nit: German "Pfeiltasten" suggests keyboard arrow keys; "Pfeil-Schaltflächen" is clearer |
| README correct, explains the idea and matches what the app does | Y | Nit: the random key with its number-of-moves option and the colour legend aren't mentioned |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 4 | Nested Field roots; `mb={numberOfMovesError ? 6 : 1}` is a layout hack to align the Random button |
| Reuse of existing code | 5 | |
| Correctness | 4 | Algorithm correct and well tested; empty input gives 100 × "X" with only the padding warning; the test changes the spec vector without a note |
| Maintainability | 4 | Visualization is 439 lines with the 13×13 grid built inline using magic offsets (13, c + 3); grid and step controls could be separate components |

**Evidence**
- `ctoapps/cryptobox/CryptoboxAlgorithm.test.js:22`: the spec's plaintext and ciphertext have the space removed, with no comment why.
- `ctoapps/cryptobox/CryptoboxComponent.jsx:175`: an outer `Field.Root`/`Field.Label` wraps `StringKey`, which renders its own `Field.Root`.
- `ctoapps/cryptobox/CryptoboxComponent.jsx:209`: `mb={numberOfMovesError ? 6 : 1}` aligns the button by hand.
- `ctoapps/cryptobox/CryptoboxVisualization.jsx:78`: "Pfeiltasten" in the German button hint (also in `readme.de.mdx`).
- `ctoapps/cryptobox/CryptoboxVisualization.jsx:224`: hard-coded grid rows/columns 13 and `c + 3` offsets, repeated at `:420`.
- `ctoapps/cryptobox/CryptoboxVisualization.jsx:194`: the inline grid-building loops make the component large.
- `ctoapps/cryptobox/CryptoboxAlgorithm.js:123`: `textToGrid` pads empty input to 100 "X" without a dedicated hint.
- `ctoapps/cryptobox/readmes/readme.en.mdx:72`: only the arrow buttons are described; the random-key length and colour legend are not.
