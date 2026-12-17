# Conventions of the CrypTool-Online repository

This repository is the website of the CrypTool project. Its main part is CrypTool-Online (CTO): interactive
"CTO apps" in `repo/ctoapps/` that teach cryptography in the browser, in English and German. Most
contributors are students who build or extend one CTO app together with an advisor. Paths below are
relative to `repo/`.

## Main rules

1. **Reuse before you build.** Before writing a component, hook or helper, look in `ctoapps/`, `common/`
   and `review/reuse-catalogue.md`.
2. **English and German, always.** Every user-facing string, `ctoapps.json` entry and readme exists in
   `en` and `de`, and both readmes match the UI. German uses the formal "Sie".
3. **Mobile first.** Every UI works on a 375 px wide phone first and is extended for wider screens: start
   with the `base` value and add larger breakpoints only where they help. The page never scrolls
   horizontally, and everything works by touch without hover.
4. **Chakra UI v3 only.** Import snippets from `chakra-ui/components/*` where one exists, icons from
   `react-icons/fa6`, and colors as semantic tokens (`fg.muted`, `bg.panel`, `colorPalette`) so dark mode
   works. No Chakra v2 APIs. Not every snippet is installed (there is no `button` or `input-group`).
5. **Crypto logic is pure and tested.** Algorithms live in `<Name>Algorithm.js` without React and have a
   colocated `<Name>Algorithm.test.js`. Components only call them and display the result.
6. **Unusual input is handled visibly.** Input that is too short, too long or contains invalid characters
   or keys gets a hint or an error message. Never crash, never truncate silently, and recompute derived
   values when their inputs change, so the app never shows a stale or invalid state.
7. **No new dependencies without approval** (`docs/contribution/contribution-guidelines.md`).
8. **Small, focused diffs.** No reformatting or refactoring of unrelated files.

## Where things are

- `ctoapps/<name>/`: one folder per CTO app; the entry `<Name>Component.jsx` receives `lang` as a prop
- `common/data/ctoapps.json`: registry of all apps; `pages/[lang]/cto/[ctoapp].jsx` generates their pages
- `common/features/cto-gui-template/`: input, options and output template for ciphers and codings
- `common/components/`, `common/hooks/`, `common/functions/`: shared UI, hooks and pure helpers
- `common/layouts/CtoAppLayout/`: app frame with header, readme, sidebar and breakpoints
- `chakra-ui/components/`: installed snippets; `chakra-ui/theme.js`: theme and semantic tokens
- `public/media/ctoappicons/`: app icons
- `docs/`: developer documentation

## Code

- JavaScript (`.js`, `.jsx`) is the norm; TypeScript is fine for new files inside `ctoapps/` and `common/`.
- Absolute imports (`common/...`, `chakra-ui/...`).
- `useCtoBreakpointValue`, not Chakra's `useBreakpointValue` (it respects the sidebar);
  `common/functions/random`, not `Math.random`; `splitIntoGraphemes`, not `split("")` (emoji-safe).
- ESLint treats warnings as errors. Common traps: `{value && <El />}` instead of `{!!value && <El />}`
  (`react/jsx-no-leaked-render`); a custom hook that returns stable setters must be listed under
  `staticHooks` in `eslint.config.mjs` (see `useKamasutraKey`).
- Prettier formatting as configured in `prettier.config.mjs` (no semicolons, double quotes).

## UI and UX (apps should look and behave alike)

- Ciphers and codings use the GUI template (`InputOptionsOutput`), not their own input and output fields.
- An explanatory hint at the top of an app is a closable `NeutralAlert`.
- Options are option cards with a reset button (`ResponsiveResetButton`) and, where useful, a copy value
  (`valueToBeCopied`) and a Random button (`FaShuffle` icon).
- Errors: all errors are merged into one `error` value passed to `useAlgorithm`, which shows it in the
  output field. Field errors use the `invalid` and `errorText` props of the `Field` snippet. Short hints
  use `<Text fontSize="sm" color="fg.muted">`.
- Sections are separated with `<Separator my={4} />`. Visualizations go into `VisualizationCollapsible`
  unless they are the main view of the app.
- Every UI works in dark mode.

## Accessibility

- Clickable elements are real buttons (Chakra `Button`, `IconButton` or `as="button"`). Icon-only buttons
  have an `aria-label` in both languages.
- Everything works with the keyboard and keeps a visible focus ring.
- Information is not conveyed by color alone.
