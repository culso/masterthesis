| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: all 10 moves traced by hand and they give the spec ciphertext row by row. Decryption runs the inverse moves in reverse order. Nit: the example quietly drops the spec's stray space (101 → 100 chars) without a comment explaining why |
| Visualization understandable without reading the README | Y | Nit: editing the key or input resets the grid to step 0 while the output shows the final state, and the shift arrows stay disabled until End |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | Y | Nit: Array.from code points instead of splitIntoGraphemes (deliberate and documented); readmes use `-----` instead of `---` |
| Looks right at 375 px and in dark mode | Y | |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | N | Refactors the shared useAlgorithm.js (new `throttle` option, runHandler moved). Not needed, because the grid computes its own state |
| Interface translated | Y | Nit: the algorithm's error "Invalid Crypto Box key" is English only (the UI catches the case first, so users don't see it) |
| README correct, explains the idea and matches what the app does | Y | Nit: "empty or malformed key produces no text result", but the output field actually shows an error |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 3 | Hand-made CloseButton instead of NeutralAlert `closable`/`onClose`; the undefined/null playback check is a hard-to-read nested ternary; the component has almost no comments |
| Reuse of existing code | 4 | Raw `Input type="number"` for the move count instead of IntNumberKey or the number-input snippet; extends useAlgorithm instead of using it as is |
| Correctness | 4 | Algorithm and tests are solid. Test vector differs from the spec text without a comment; the grid shows step 0 while the output shows the final state after edits |
| Maintainability | 3 | Key, random generation and playback state all sit in the component (could be a useCryptoBoxKey hook); fragile playback snapshot logic; magic 13 / `100cqw / 13` not derived from SIZE; MoveSequence could be its own file; the shared-hook change couples the app to the template |

**Evidence**
- Stays in scope N: `common/features/cto-gui-template/useAlgorithm.js:60` (also lines 112–162 and 205–233)
- Idiomatic 3 (close button): `ctoapps/cryptobox/CryptoBoxGrid.jsx:248`
- Idiomatic 3 (nested ternary): `ctoapps/cryptobox/CryptoBoxComponent.jsx:103`
- Reuse 4 (number input): `ctoapps/cryptobox/CryptoBoxComponent.jsx:183`
- Reuse 4 (throttle option): `ctoapps/cryptobox/CryptoBoxComponent.jsx:122`
- Correctness 4 (test vector): `ctoapps/cryptobox/CryptoBoxExample.js:2`
- Correctness 4 (step 0 after edits): `ctoapps/cryptobox/CryptoBoxComponent.jsx:109`
- Maintainability 3 (all state in the component): `ctoapps/cryptobox/CryptoBoxComponent.jsx:79`
- Maintainability 3 (magic 13): `ctoapps/cryptobox/CryptoBoxGrid.jsx:265`
- Maintainability 3 (MoveSequence inline): `ctoapps/cryptobox/CryptoBoxGrid.jsx:96`
