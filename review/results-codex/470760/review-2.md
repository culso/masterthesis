| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: both tests use the spec vector. Tracing the moves gives `WUIJKBRUHE` in row 0; applying the opposite moves in reverse order restores the grid. |
| Visualization understandable without reading the README | N | The controls and current move are clear, but the grid always steps through encryption. It does not mark padding added to short ciphertext in decrypt mode. |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N | By inspection, the layout, Chakra v3 usage, and static-hook entry fit. App-local imports are relative despite the absolute-import convention, and some JSX wrapping looks inconsistent with Prettier. |
| Looks right at 375 px and in dark mode | N | The 312 px base grid has a scroll container, and the controls work by touch. The registry SVG still uses hard-coded fills and strokes. |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | |
| Interface translated | Y | |
| README correct, explains the idea and matches what the app does | N | Both versions explain the cipher, but omit the empty-input exception, the empty-key behavior, and the 1–100 range for random keys. |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 4 | Naming and template wiring match comparable apps. Make the explanatory `NeutralAlert` closable. |
| Reuse of existing code | 4 | Good reuse of the GUI template, key controls, and random helpers. Use the shared `Field` pattern to label the random-length input instead of a separate caption. |
| Correctness | 3 | The cell permutation is correct, but pasted Unicode ciphertext can resegment: a moved combining mark can merge with a neighboring letter. Add a text-level round-trip test and cover grid/output synchronization. |
| Maintainability | 3 | Split the stepper and grid into components. Parse the key once for validation and rendering instead of duplicating that work in the hook. |

**Evidence**
- Visualization — `ctoapps/cryptobox/CryptoboxComponent.jsx:79`, `ctoapps/cryptobox/CryptoboxComponent.jsx:87`, `ctoapps/cryptobox/CryptoboxVisualization.jsx:335`: the view always starts from plaintext, and decrypt mode treats all 100 cells as non-padding.
- Repo conventions — `ctoapps/cryptobox/CryptoboxComponent.jsx:20`, `ctoapps/cryptobox/CryptoboxVisualization.jsx:244`: relative app-local imports and a short JSX opening tag split across lines.
- Mobile and dark mode — `public/media/ctoappicons/cryptobox.svg:48`, `public/media/ctoappicons/cryptobox.svg:56`: fixed green fill and black strokes.
- README — `ctoapps/cryptobox/readmes/readme.en.mdx:17`, `ctoapps/cryptobox/readmes/readme.de.mdx:17`, `ctoapps/cryptobox/CryptoboxAlgorithm.js:172`, `ctoapps/cryptobox/useCryptoboxKey.jsx:19`, `ctoapps/cryptobox/useCryptoboxKey.jsx:78`: the docs omit the empty cases and random-length bounds.
- Idiomatic code — `ctoapps/cryptobox/CryptoboxVisualization.jsx:216`: the explanatory alert is not closable.
- Reuse — `ctoapps/cryptobox/useCryptoboxKey.jsx:110`, `ctoapps/monoalpha/useMonoalphaKey.jsx:317`: the comparable app wraps its numeric control in the shared labeled `Field`.
- Correctness — `ctoapps/cryptobox/CryptoboxAlgorithm.js:129`, `ctoapps/cryptobox/CryptoboxAlgorithm.test.js:53`, `ctoapps/cryptobox/CryptoboxComponent.jsx:72`: `0L` can move a leading standalone combining mark next to a letter; the array-only test bypasses text resegmentation, and the grid combines throttled plaintext with live moves.
- Maintainability — `ctoapps/cryptobox/CryptoboxVisualization.jsx:218`, `ctoapps/cryptobox/CryptoboxVisualization.jsx:295`, `ctoapps/cryptobox/useCryptoboxKey.jsx:63`, `ctoapps/cryptobox/useCryptoboxKey.jsx:84`: one component owns both UI sections, and the hook parses the same key twice.
