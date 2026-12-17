| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: I traced all 10 moves by hand and the ciphertext matches. The test drops the space in "BLACK QUARTZ" without a comment; with the space the spec text has 101 characters. |
| Visualization understandable without reading the README | Y | Legend says faded cells are padding, but padding is only faded when encrypting |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | Y | Nit: `Field.Root` wraps `StringKey`/`IntNumberKey`, which have their own `Field.Root`, so the label isn't linked to the input |
| Looks right at 375 px and in dark mode | Y | |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | |
| Interface translated | Y | |
| README correct, explains the idea and matches what the app does | Y | Nit: doesn't mention the random key option or that moves must be uppercase |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 4 | Nested `Field.Root` around key inputs that bring their own; Random button spacing uses a magic `mb={6 : 1}` |
| Reuse of existing code | 5 | |
| Correctness | 4 | Padding isn't faded when decrypting; an arrow shift made at an earlier step is added at the end of the key and the grid jumps; test vector changed without a note |
| Maintainability | 4 | Visualization is 439 lines; grid and step controls could be separate components; shift-button creation repeated 4 times; magic numbers 13 and `+3` |

**Evidence**
- `ctoapps/cryptobox/CryptoboxAlgorithm.test.js:22`: test vector without the spec's space, and no comment explaining why
- `ctoapps/cryptobox/CryptoboxVisualization.jsx:266`: `isPadding` only applies to `direction === "encrypt"`, but the legend at `:46` promises faded padding in general
- `ctoapps/cryptobox/CryptoboxComponent.jsx:175`: `Field.Root` wraps `StringKey`, which renders its own `Field.Root` (same for `IntNumberKey` at `:193`)
- `ctoapps/cryptobox/CryptoboxComponent.jsx:209`: `mb={numberOfMovesError ? 6 : 1}` is a magic layout value
- `ctoapps/cryptobox/CryptoboxComponent.jsx:138`: `handleShift` always adds the move to the end of the key, wherever the stepper is
- `ctoapps/cryptobox/CryptoboxVisualization.jsx:196`: grid building with four nearly identical `ShiftButton` blocks; `repeat(13, …)` at `:420` and `c + 3` offsets are magic numbers
