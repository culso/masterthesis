# Checklist

Answer each item for the final state of the contribution with **Y** or **N**. Answer **N** when a
maintainer would request a change on that point before merging; a mere nit stays **Y** with the nit in
the comment. Items marked *not judged* need a build or a browser: write `–` in the result column and leave
the comment empty.

1. **Builds**: *not judged.*
2. **Test vector passes (decryption round-trips)**: judged by reading. Check that the test file contains
   the spec's test vector for encryption and decryption, and trace it (or a shortened version) through the
   algorithm by hand far enough to be confident. Start the comment with "By reading:".
3. **Visualization understandable without reading the README**: labels, captions and controls explain
   what the grid shows and what a step does; the current move is visible; the visualization shows the
   same state as the output.
4. **Follows repo conventions (Prettier/ESLint clean, Chakra v3, same folder structure as other ctoapps/)**:
   folder `ctoapps/<slug>/` with `<Name>Component.jsx`, `<Name>Algorithm.js` (pure, no React) and a
   colocated `<Name>Algorithm.test.js`, `readmes/readme.{en,de}.mdx`; registry entry in
   `common/data/ctoapps.json` and icon in `public/media/ctoappicons/`; absolute imports; Chakra v3 APIs only
   (no v2 props such as `isDisabled`, `colorScheme`, `spacing` on stacks, `useColorModeValue`), snippets
   from `chakra-ui/components/`, icons from `react-icons/fa6`; obvious lint traps (leaked renders, missing
   hook deps, unused imports, a custom hook with stable setters missing from `staticHooks` in
   `eslint.config.mjs`); formatting that looks Prettier-formatted. Lint and Prettier are judged by reading
   only; say so if something looks doubtful instead of claiming it fails.
5. **Looks right at 375 px and in dark mode**: judged from the code. Responsive: `base` values first, then
   larger breakpoints; `useCtoBreakpointValue`, not `useBreakpointValue`; no fixed widths or `minW` that add
   up to more than ~340 px of content; wide grids, tables or SVGs scale (`viewBox` with `width="100%"`) or
   sit in a container with `overflowX="auto"`; no hover-only interaction. Dark mode: semantic tokens (`fg`,
   `fg.muted`, `bg.panel`, `border`, `colorPalette.*`) instead of `white`, `black`, `gray.100` or hex
   colors; SVG `fill`/`stroke` via `currentColor` or CSS variables, not hard-coded colors; `_dark` only
   where a token doesn't fit.
6. **Stays in scope (no changes to unrelated files, no new dependencies without a reason)**: every changed
   file outside `ctoapps/<slug>/`, `ctoapps.json` and the icon needs a reason (a `staticHooks` entry in
   `eslint.config.mjs` is justified; reformatted or refactored foreign files or entries are not); any
   change to `package.json` or `package-lock.json` counts as a new dependency.
7. **Interface translated**: every user-facing string in `en` and `de` (labels, hints, errors, warnings,
   button texts, `aria-label`s, visualization captions, default texts and examples); both languages in
   `ctoapps.json` (title, description, `urlInputFields` titles); German uses the formal "Sie"; no English
   left in the German UI, no German in the English UI; strings selected by the `lang` prop.
8. **README correct, explains the idea and matches what the app does**: both readmes exist and say the
   same; the cipher is explained correctly (compare with the spec); every option, mode, padding/truncation
   behaviour and example in the readme matches the code; no features described that the app lacks, no
   major app behaviour left unexplained; MDX consistent with other apps' readmes.
