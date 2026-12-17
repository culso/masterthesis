| Done checklist | Result (Y/N) | Comment |
|---|---|---|
| Builds | – | |
| Test vector passes (decryption round-trips) | Y | By reading: both tests use the spec vector. Row 0 starts as `THEQUICKBR`, reaches `WUIJKBRTHE` before `HU`, and finishes as `WUIJKBRUHE`. Decryption undoes the moves in reverse order. |
| Visualization understandable without reading the README | N | The captions and move highlight are clear, but a key edit can replay new moves against stale decrypted plaintext. |
| Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/) | N | By inspection, the uncoerced JSX `&&` guards look incompatible with the leaked-render rule. |
| Looks right at 375 px and in dark mode | N | The grid has a mobile scroll container and uses semantic tokens, but the registry SVG hard-codes its fills and strokes. |
| Stays in scope (no changes to unrelated files, no new dependencies without a reason) | Y | |
| Interface translated | Y | |
| README correct, explains the idea and matches what the app does | N | Both readmes omit the empty-input exception, the no-move key behavior, and the 1–100 random-move range. |

| Criterion | Score (1–5) | Comment |
|---|---|---|
| Idiomatic code beyond lint rules (naming, CTO patterns, readability) | 4 | Naming and layout follow the neighboring apps; the explanatory `NeutralAlert` should be closable. |
| Reuse of existing code | 4 | Good reuse of the GUI template, key controls, and random helpers. Use the shared `Field` snippet to label the random-length input. |
| Correctness | 3 | The grid can get ahead of the output. Graphemes can also merge when joined and re-entered, which the pre-segmented emoji test misses. |
| Maintainability | 3 | Split the stepper and grid into separate components, and avoid parsing the key separately for validation and display. |

**Evidence**
- Checklist 3 — `ctoapps/cryptobox/CryptoboxComponent.jsx:72`, `ctoapps/cryptobox/CryptoboxComponent.jsx:80`, `ctoapps/cryptobox/CryptoboxComponent.jsx:116`: the grid combines plaintext from the throttled algorithm with live moves.
- Checklist 4 — `ctoapps/cryptobox/useCryptoboxKey.jsx:106`, `eslint.config.mjs:140`: the JSX guards use neither coercion nor a ternary for the guarded expressions.
- Checklist 5 — `public/media/ctoappicons/cryptobox.svg:48`, `public/media/ctoappicons/cryptobox.svg:56`: the icon paths use literal green and black colors.
- Checklist 8 — `ctoapps/cryptobox/readmes/readme.en.mdx:17`, `ctoapps/cryptobox/readmes/readme.de.mdx:17`, `ctoapps/cryptobox/CryptoboxAlgorithm.js:172`, `ctoapps/cryptobox/useCryptoboxKey.jsx:19`, `ctoapps/cryptobox/useCryptoboxKey.jsx:29`: the docs omit the empty-input exception and key-option details.
- Idiomatic code — `ctoapps/cryptobox/CryptoboxVisualization.jsx:216`: the hint alert has no `closable` prop.
- Reuse — `ctoapps/cryptobox/useCryptoboxKey.jsx:110`, `ctoapps/monoalpha/useMonoalphaKey.jsx:317`: the new card uses standalone text where the comparable app uses a labeled `Field`.
- Correctness — `ctoapps/cryptobox/CryptoboxComponent.jsx:80`, `ctoapps/cryptobox/CryptoboxComponent.jsx:116`, `ctoapps/cryptobox/CryptoboxAlgorithm.test.js:53`: the grid mixes derived plaintext and live moves; the emoji test skips serialization and re-entry, where a leading combining mark moved after a letter can merge with it.
- Maintainability — `ctoapps/cryptobox/CryptoboxVisualization.jsx:218`, `ctoapps/cryptobox/CryptoboxVisualization.jsx:295`, `ctoapps/cryptobox/useCryptoboxKey.jsx:63`, `ctoapps/cryptobox/useCryptoboxKey.jsx:84`: one component owns both UI sections, and the hook parses the key twice.
