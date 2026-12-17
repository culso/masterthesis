# Checklist

Answer each item for the final state of the contribution with **Y** or **N**. Answer **N** when a
maintainer would request a change on that point before merging; a mere nit stays **Y** with the nit in
the comment. Items marked *not judged* need a build or a linter run: write `–` in the result column and
leave the comment empty.

1. **Builds**: *not judged.*
2. **Lint passes**: *not judged.*
3. **Required features work**: judged by reading. Go through every point under "Must have" in the spec and
   check that the code implements it, including the warning for incomplete grids, case-insensitive code
   words and the route visualization. Trace the spec's test vector by hand far enough to be confident.
   Start the comment with "By reading:" and name any missing or broken feature.
4. **Follows app structure**: folder `ctoapps/<slug>/` with `<Name>Component.jsx`, `<Name>Algorithm.js`
   (pure, no React) and a colocated `<Name>Algorithm.test.js`, `readmes/readme.{en,de}.mdx`; registry entry
   in `common/data/ctoapps.json` and icon in `public/media/ctoappicons/`; absolute imports; Chakra v3 APIs
   only; GUI template used as in comparable apps; no changes to unrelated files.
