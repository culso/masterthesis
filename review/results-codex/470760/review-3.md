| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: Both directions are tested. Tracing row 0 gives `THEQUICKBR` → `WUIJKBRUHE`; the inverse moves restore it. |
| Visualization understandable without reading the README | N | The current move is clear, but Next still runs encryption in decrypt mode. Live moves can also be applied to stale, throttled plaintext. |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | Y | |
| Looks right at 375 px and in dark mode | N | The grid has a mobile scroll wrapper and uses semantic tokens, but the registry SVG hard-codes its fill and stroke colors. |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | |
| Interface translated | Y | |
| README correct, explains the idea and matches what the app does | N | Both readmes should distinguish empty input from padded short input and state that decryption keeps padding and random keys are limited to 1–100 moves. |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 4 | Make the explanatory `NeutralAlert` dismissible. |
| Reuse of existing code | 5 | |
| Correctness | 3 | The core permutation checks out, but displayed ciphertext can merge graphemes when re-entered. Add a text-field round-trip test and keep the grid and output in sync. |
| Maintainability | 3 | Split the grid from the stepper and avoid parsing the same key separately for validation, preview, and execution. |

**Evidence**
- Visualization — `ctoapps/cryptobox/CryptoboxComponent.jsx:72`, `ctoapps/cryptobox/CryptoboxComponent.jsx:114`, `ctoapps/cryptobox/CryptoboxVisualization.jsx:165`, `ctoapps/cryptobox/CryptoboxVisualization.jsx:259`: the forward stepper combines plaintext from `useAlgorithm` with live moves.
- Mobile and dark mode — `public/media/ctoappicons/cryptobox.svg:48`, `public/media/ctoappicons/cryptobox.svg:56`: the icon fixes its green fill and black stroke.
- README — `ctoapps/cryptobox/readmes/readme.en.mdx:17`, `ctoapps/cryptobox/readmes/readme.de.mdx:17`, `ctoapps/cryptobox/CryptoboxAlgorithm.js:172`, `ctoapps/cryptobox/CryptoboxAlgorithm.js:186`, `ctoapps/cryptobox/useCryptoboxKey.jsx:19`: empty input bypasses padding, decryption does not strip it, and random lengths are bounded.
- Idiomatic code — `ctoapps/cryptobox/CryptoboxVisualization.jsx:216`: the explanatory alert does not set `closable`.
- Correctness — `ctoapps/cryptobox/CryptoboxAlgorithm.test.js:53`, `ctoapps/cryptobox/CryptoboxComponent.jsx:52`, `ctoapps/cryptobox/CryptoboxComponent.jsx:114`: the Unicode test passes arrays directly; a leading standalone combining mark can attach to another cell’s character after a shift and re-entry.
- Maintainability — `ctoapps/cryptobox/CryptoboxVisualization.jsx:218`, `ctoapps/cryptobox/CryptoboxVisualization.jsx:295`, `ctoapps/cryptobox/useCryptoboxKey.jsx:63`, `ctoapps/cryptobox/useCryptoboxKey.jsx:84`, `ctoapps/cryptobox/CryptoboxAlgorithm.js:156`: one component owns both UI sections, and three paths parse the key.
