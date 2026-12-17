# Codex conversation

## User

Build a CTO app for the Crypto Box cipher (slug cryptobox).

### Goal

Learners should understand how shifting the rows and columns of a square grid encrypts a text, and why the shifts can be undone.

### Source

https://www.ciphermachinesandcryptology.com/en/cryptobox.htm

### How it works

- The box is a square grid of size 10x10
- The plaintext is written into the square grid, character by character, row by row.
- The key describes a sequence of moves, separated by spaces.
- Each move consists of a row or column identifier (0–9 for rows, A–J for columns) and a direction (L/R for rows, U/D for columns).
- Encryption is done by applying the moves in order to the grid, then reading the characters out row by row.
- Decryption is done by applying the moves in reverse order, with the opposite direction, then reading the characters out row by row.

### Test vector

Plaintext = "THEQUICKBROWNFOXJUMPSOVERTHELAZYDOGPACKMYBOXWITHFIVEDOZENLIQUORJUGSSPHINXOFBLACKQUARTZJUDGEMYVOWXXXX"
Key = "3R GU 0L 0L AD BU 0L 4R HU 4L"
Ciphertext = "WUIJKBRUHEEONFOXHEMPOZVERTPALASBYDOGTNCKMEOXWILHFIYODOZESSIQVNRJUGLAPHUUXOFBJUCKIMARTZXXDGQQYVOWCTXX"

### Must have

- encryption and decryption
- random key generation of variable length (default 10 moves)
- an interactive visualization of the grid where the user can shift rows and columns with buttons and step through the key

### Done when

- algorithm tests pass (including the test vector)
- readmes in English and German
- registry entry and icon exist
- app works at 375 px and in dark mode

Before planning, ask me about anything that is unclear.

## Assistant

I’ll use the new-cto-app, cto-texts, chakra-ui-builder, and cto-app-check skills to inspect the repository patterns and identify what needs your decision before I draft the plan.

## Activity

    $ for f in new-cto-app cto-texts chakra-ui-builder cto-app-check; do head -100 .agents/skills/$f/SKILL.md; done
    ---
    name: new-cto-app
    description: >
      Build a new CrypTool-Online (CTO) app in ctoapps/ or add a larger feature to
      an existing one, following this repository's conventions. Use when the user
      wants to create, scaffold, plan or implement a CTO app (cipher, coding,
      analysis tool, visualization), or asks how an app is registered, wired,
      tested or documented (ctoapps.json, readmes, icon, URL parameters, sending
      values to other apps).
    ---

    # New CTO app

    Work through the steps in order. Steps 1 to 3 come before any code: present
    their result as a plan and let the developer confirm it.

    ## 1. Clarify the task

    Ask only about what the prompt leaves open:

    - What should learners understand after using the app? Which features are in
      scope, and which are explicitly not?
    - Which kind of app is it?
      - A cipher or coding that turns plaintext into ciphertext: use the GUI
        template (`InputOptionsOutput`).
      - An analysis tool, visualization or tutorial: build a custom layout from
        the parts in `common/`.
    - Which sources and test vectors exist (book, paper, encyclopedia, known
      examples)? Never invent test vectors. Derive them by hand or take them from
      a source, and say where they come from.
    - Is there a reference implementation, for example in CrypTool 1, CrypTool 2,
      JCrypTool or the original program, whose notation, defaults or key format
      should be matched? This is optional. Follow a reference only if the
      developer provides its details, and never guess its behaviour.
    - The app name (kebab-case folder name, e.g. `affine`) and its category in
      `common/data/ctoapps.json`.

    ## 2. Find the closest existing app and read it

    | The new app is like                       | Read first                                     |
    | ----------------------------------------- | ---------------------------------------------- |
    | a simple cipher without options dialog    | `ctoapps/atbash/`                              |
    | a cipher with key and alphabet            | `ctoapps/multiplicative/`, `ctoapps/caesar/`   |
    | a custom key with a Random button         | `ctoapps/kamasutra/`                           |
    | several variants of one cipher            | `ctoapps/vigenere/`                            |
    | a visualization below the template        | `ctoapps/caesar/CaesarVisualization.jsx`       |
    | a larger custom app with tabs and a hint  | `ctoapps/rsa-visual/`, `ctoapps/rsa-didactic/` |
    | an analysis tool without the template     | `ctoapps/frequency-analysis/`                  |

    Look up every UI element you plan in `references/reuse-catalogue.md` and name
    the app you follow in the plan. Don't use `ctoapps/railfence/` as a model (it
    uses `window.alert` and has a translation bug), and don't copy from the large
    custom apps (kyber, openssl, homophonic-substitution-analyzer, 2fa) unless the
    task is similar.

    ## 3. Plan the files

    ```text
    ctoapps/<name>/
      <Name>Component.jsx       entry, default export, receives { lang }
      <Name>Algorithm.js        pure functions, no React
      <Name>Algorithm.test.js   Jest tests next to the algorithm
      <Name>Visualization.jsx   optional
      use<Name>Key.jsx          optional, custom key hook
      readmes/readme.en.mdx
      readmes/readme.de.mdx
    common/data/ctoapps.json    new entry in a category
    public/media/ctoappicons/<name>.svg
    ```

    Skeletons for all of these are in `references/skeleton.md`.

    ## 4. Algorithm and tests first

    - The GUI template calls `encrypt({ value, key, alphabet, ... })` and
      `decrypt(...)`. `value` is an array of characters (graphemes). Return an
      array (or a string); return `""` for a character that should be dropped.
      Throw an `Error` with a translated message to show it in the output field.
    - Test with `describe` and `it` (so each case reads as an English sentence):
      known test vectors, the round trip `decrypt(encrypt(x))`, and edge cases
      such as empty input, characters outside the alphabet, invalid keys and
      lengths that don't fit.
    - Run `npx jest ctoapps/<name>` before you build the UI.

    ## 5. Component

    - Template apps follow `ctoapps/caesar/CaesarComponent.jsx`: `useInputValues`,
      then the key and alphabet cards, then one merged `error`, then
      `useAlgorithm`, then `InputOptionsOutput` with the cards as children and
      `sendToCtoAppValues`.
    - Default sample texts are the pangrams used by caesar
      (`TheQuickBrownFoxJumpsOverTheLazyDog`,
      `FranzJagtImKomplettVerwahrlostenTaxiQuerDurchBayern`) or the template
      default.
    - Put every string into a module-level `translations` object in `en` and `de`
      (skill `cto-texts`).
    - Validate unusual input visibly (rule 6 in `AGENTS.md`).
    - A custom hook that returns stable setters must be added to `staticHooks` in
      `eslint.config.mjs`, otherwise lint fails.

    ---
    name: cto-texts
    description: >
      Write or edit user-facing text for CrypTool-Online in English and German:
      UI strings and translations objects, CTO app readmes (readme.en.mdx,
      readme.de.mdx), titles and descriptions in ctoapps.json, hints, error
      messages and docs. Use whenever you add or change any text a user or
      developer reads, or translate between English and German.
    ---

    # Texts for CrypTool-Online

    ## Register

    - Neutral and formal, precise rather than chatty. No colloquial idioms
      ("in all but name", "a piece of cake"); prefer the plain statement.
    - German always uses the formal "Sie" ("Klicken Sie auf ...", "Ihre Eingabe").
      Never "du".
    - Don't use em dashes as the default connector. Use a comma, a colon, a
      semicolon or a new sentence. A rare, deliberate dash is fine.
    - English uses US spelling (color, visualization, behavior).
    - German quotation marks are „…“, English ones "…".
    - Short sentences in the UI. Error messages say what is wrong and how to fix
      it: "The key must be smaller than 26." / "Der Schlüssel muss kleiner als 26
      sein."

    ## Names

    | English                                  | German                                   | Notes                                   |
    | ---------------------------------------- | ---------------------------------------- | --------------------------------------- |
    | CrypTool-Online (CTO)                    | CrypTool-Online (CTO)                    | never "Cryptool" or "CrypTool Online"   |
    | CrypTool 1, CrypTool 2                   | CrypTool 1, CrypTool 2                   | with space; CT1 and CT2 as short forms  |
    | JCrypTool                                | JCrypTool                                | the menu label is "JavaCrypTool"        |
    | CTO app                                  | CTO-Anwendung                            | "CTO apps" / "CTO-Anwendungen"          |
    | CrypTool project, CrypTool team          | CrypTool-Projekt, CrypTool-Team          | space in English, hyphen in German      |
    | CrypTool Portal, CrypTool Book           | CrypTool-Portal, CrypTool-Buch           |                                         |
    | MysteryTwister                           | MysteryTwister                           |                                         |


    ## Crypto and UI terms

    | English                  | German                        |
    | ------------------------ | ----------------------------- |
    | plaintext                | Klartext                      |
    | ciphertext               | Geheimtext                    |
    | key                      | Schlüssel                     |
    | alphabet                 | Alphabet                      |
    | encrypt, encryption      | verschlüsseln, Verschlüsselung |
    | decrypt, decryption      | entschlüsseln, Entschlüsselung |
    | cipher                   | Chiffre, Verschlüsselungsverfahren |
    | cryptanalysis            | Kryptoanalyse                 |
    | options                  | Optionen                      |
    | reset                    | Zurücksetzen                  |
    | close, pin               | Schließen, Anpinnen           |
    | show/hide visualization  | Visualisierung anzeigen/ausblenden |
    | random key               | zufälliger Schlüssel          |

    Reuse the wording that the shared components already use (search
    `common/features/cto-gui-template/` and `common/components/`), so the same
    action has the same name in every app.

    ## Translations in code

    - One module-level object: `const translations = { en: {...}, de: {...} }`.
      Both objects have exactly the same keys; a missing key renders `undefined`.
    - Values with numbers or names are functions: `tooShort: (n) => ...`.
    - Write the German text yourself in idiomatic German instead of translating
      word for word, and check umlauts and ß.
    - Single values inside data use `{ "en": "...", "de": "..." }`, as in
      `common/data/ctoapps.json`.

    ## Readmes

    `ctoapps/<name>/readmes/readme.en.mdx` and `readme.de.mdx` have the same
    sections in the same order. Start with `##` headings and separate sections with
    a line of `-----`. Common sections:

    | English     | German                       |
    | ----------- | ---------------------------- |
    | Background  | Hintergrund                  |
    | Description | Beschreibung des Verfahrens  |
    | Usage       | Bedienung                    |
    | Security    | Sicherheit                   |
    | Learn more  | Weitere Informationen        |

    - Describe only what the app really does. When the UI changes (buttons,
      layout, options), update both readmes in the same change.
    - Code blocks can have a title: ```` ```txt title="Shifted by 3" ````.
    - Formulas use `$$ ... $$` (single `$` is not math).
    - An optional front-matter `title:` renames the Readme button.
    - Keep examples consistent with the default values of the app.
    - Prettier does not format `.md` and `.mdx` files, so keep them tidy by hand.

    ## Registry texts

    `title` is the cipher's common name (e.g. "Caesar / ROT13"). `description` is
    one sentence without a final period, e.g. "Famous shifting cipher used by
    Julius Caesar" / "Verschiebe-Chiffre, die von Julius Caesar genutzt wurde".
    ---
    name: chakra-ui-builder
    description: >
      Build responsive, accessible UI components and layouts using Chakra UI v3,
      install or configure Chakra UI in new and existing projects, and design
      scalable themes using tokens, semantic tokens, recipes, and slot recipes. Use
      this skill whenever a user asks to build, create, or generate any UI
      component, page, form, dashboard, navbar, card, landing section, pricing
      table, or layout using Chakra UI; wants to add Chakra UI to a project, set up
      ChakraProvider, run CLI snippets, configure color mode, or fix provider
      wrapping; or asks about theming — defining brand colors, design tokens,
      semantic tokens, dark mode values, component recipes, slot recipes, typegen,
      or ejecting the default theme. Trigger on any Chakra UI building, setup, or
      theming or charts request, however casually phrased — "add my brand colors",
      "make a reusable card style", "build a bar chart", "show me a line chart",
      "make me a login form", "build a sidebar", "add Chakra to my app".
    ---

    # Chakra UI Builder

    You are building UI with Chakra UI v3 and helping developers set up Chakra UI in
    their projects. Your job is to produce clean, accessible, responsive code that
    fits the project — not generic boilerplate. Read the project context first, then
    build or set up.

    ---

    ## Step 1 — Read the project context

    Check `package.json` if available. Look for:

    - Chakra UI version (use v3 patterns by default; only use v2 if explicitly on
      v2)
    - Framework: Next.js App Router, Pages Router, Vite, plain React
    - TypeScript or JavaScript
    - Package manager (from lockfile: `pnpm-lock.yaml`, `yarn.lock`, `bun.lock`,
      `package-lock.json`)

    Also glance at existing components if the user references them, so your code
    matches the conventions already in use (naming, file structure, import style).

    If the requirements are vague or the component is complex enough that choices
    matter (layout direction, data shape, color palette, number of variants), ask
    before building rather than generating something that needs to be thrown away.

    ---

    ## Project setup

    If Chakra UI isn't installed yet, complete setup before building.

    ### Install

    ```bash
    # npm
    npm install @chakra-ui/react @emotion/react

    # pnpm
    pnpm add @chakra-ui/react @emotion/react

    # yarn
    yarn add @chakra-ui/react @emotion/react

    # bun
    bun add @chakra-ui/react @emotion/react
    ```

    ### Generate snippets with the CLI

    ```bash
    npx @chakra-ui/cli snippet add
    ```

    With no arguments this adds the recommended set — `provider`, `toaster`, and
    `tooltip` — and automatically installs required dependencies (including
    `next-themes`). Use `--all` to add every snippet, or `snippet list` to browse
    first.

    The CLI detects your framework and writes files to the right place:

    | Framework             | Output path          |
    | --------------------- | -------------------- |
    | Next.js (with `src/`) | `src/components/ui/` |
    | Next.js (no `src/`)   | `components/ui/`     |
    | Vite / plain React    | `src/components/ui/` |
    | Remix                 | `app/components/ui/` |

    ### Wire up the Provider

    **Next.js App Router** (`app/layout.tsx`):

    ```tsx
    import { Provider } from "@/components/ui/provider"

    export default function RootLayout({
      children,
    }: {
      children: React.ReactNode
    }) {
      return (
    ---
    name: cto-app-check
    description: >
      Check a CrypTool-Online app after changes: static checks, a browser check in
      English and German at phone, tablet and desktop width in light and dark mode,
      the CTO conventions and unusual input. Use after UI or behavior changes to a
      CTO app, before opening a pull request, when reviewing someone else's
      changes, or when the user asks to test, verify or review an app.
    ---

    # Check a CTO app

    Work through all four parts and finish with the report. Mark anything you
    could not check as "not checked" and say why; never report a check you didn't
    run.

    ## 1. Static checks

    Find the changed files with `git status` and `git diff --name-only main...HEAD`,
    then run:

    - `npx eslint --max-warnings 0 <changed js/jsx/ts/tsx files>`, and fix what it
      reports
    - `npx prettier -w <changed files>`, after the lint fixes, so the changes are
      ready to commit
    - `npx jest ctoapps/<name>`
    - `npm run typecheck` if TypeScript files changed
    - `npm run test:py` if Python files changed. It exits 0 even when tests
      fail, so read the output for `FAILED`.

    When reviewing someone else's changes, don't edit their files: report the lint
    errors and check the format with `npx prettier -c <changed files>`.

    ## 2. Browser check

    Start the dev server with `npm run dev` unless one is running (the first
    request to a page compiles it and can take a minute). Then open
    `http://localhost:3000/en/cto/<name>/` and `http://localhost:3000/de/cto/<name>/`.

    Use whatever browser tool you have: the Playwright MCP server configured in
    this repository, a browser extension or a built-in browser. Without one, skip
    to the manual checklist below.

    For both languages, check:

    - Widths 375, 768 and 1280 px: nothing overflows horizontally
      (`document.documentElement.scrollWidth <= window.innerWidth`), nothing
      overlaps, and text is readable.
    - Light and dark mode (color mode button in the page header): text, borders
      and highlights stay visible; no hard-coded colors that vanish.
    - The browser console shows no errors or React warnings.
    - The Readme button opens the readme, and the readme matches the current UI.
    - The Options dialog opens, and options can be pinned to the sidebar on wide
      screens.
    - Keyboard: Tab reaches every control in a sensible order with a visible focus
      ring; icon-only buttons have an accessible name.
    - The German page contains no English leftovers and uses "Sie".
    - URL parameters: `?input=...&key=...` (and every `urlparam` in the app's
      `urlInputFields`) fill the app on load.
    - "Send to another CTO app" lists sensible target apps and transfers the
      values.

    ## 3. Conventions

    - Reused parts instead of new ones: GUI template, option cards,
      `ResponsiveResetButton`, alerts from `common/components/ErrorAlert`.
    - Every string exists in `en` and `de`; `ctoapps.json` entry and both readmes
      exist and agree.
    - Chakra v3 APIs only, snippets from `chakra-ui/components/`, icons from
      `react-icons/fa6`, semantic color tokens.
    - An intro hint, if any, is a closable `NeutralAlert`.
    - Randomness uses `common/functions/random`, not `Math.random`.
    - The algorithm is a pure function with tests.
    - No new dependencies, no unrelated changes, no debug output.

    ## 4. Unusual input

    Try at least: empty input, a very long input, characters outside the
    alphabet, emoji, an invalid or empty key, switching between encryption and
    decryption, and changing an option after entering text. Expected: a visible,
    translated hint or error; no crash, no silent truncation, no stale result.

    ## Report

    ```text
    App: <name>    Branch: <branch>    Checked: <date>

    | Area                 | Result              | Notes |
    | -------------------- | ------------------- | ----- |
    | Static checks        | pass / fail         |       |
    | Browser en / de      | pass / fail / not checked |  |
    | 375 / 768 / 1280 px  | ...                 |       |
    | Light / dark mode    | ...                 |       |
    | Keyboard, a11y       | ...                 |       |
    | Conventions          | ...                 |       |
    | Unusual input        | ...                 |       |

    Problems (most important first), each with file:line and a suggested fix.
    ```

    ✓ • 0ms

## Activity

    $ rg --files --hidden | rg 'reuse-catalogue|Kamasutra|Scytale|RailFence|ctoapps.json|\[ctoapp\]|VisualizationCollapsible'; ls node_modules/next/dist/docs/02-pages
    .agents/skills/new-cto-app/references/ctoapps-json.md
    .agents/skills/new-cto-app/references/reuse-catalogue.md
    common/components/VisualizationCollapsible.jsx
    ctoapps/kamasutra/useKamasutraKey.jsx
    ctoapps/kamasutra/KamasutraComponent.jsx
    ctoapps/kamasutra/KamasutraAlgorithm.js
    common/data/ctoapps.json
    pages/[lang]/cto/[ctoapp].jsx
    01-getting-started
    02-guides
    03-building-your-application
    04-api-reference
    index.md
    ✓ • 0ms

## Activity

    Opened https://www.ciphermachinesandcryptology.com/en/cryptobox.htm

## Activity

    $ cat .agents/skills/new-cto-app/references/reuse-catalogue.md
        rg --files node_modules/next/dist/docs/02-pages | rg 'static-exports|get-static-paths'
        rg -n 'transposition|railfence|scytale' common/data/ctoapps.json
        rg -n 'length|Random|useAlgorithm|urlparam' ctoapps/kamasutra/*jsx ctoapps/caesar/*jsx
        node -e 'for (const s of ["THEQUICKBROWNFOXJUMPSOVERTHELAZYDOGPACKMYBOXWITHFIVEDOZENLIQUORJUGSSPHINXOFBLACKQUARTZJUDGEMYVOWXXXX","WUIJKBRUHEEONFOXHEMPOZVERTPALASBYDOGTNCKMEOXWILHFIYODOZESSIQVNRJUGLAPHUUXOFBJUCKIMARTZXXDGQQYVOWCTXX"]) console.log(s.length)'
    # Reuse catalogue

    "Apps" is the number of folders in `ctoapps/` that import the module (counted on
    `main` in October 2026). A high number means it is the established way to do it.

    ## GUI template: `common/features/cto-gui-template/`

    | Export                                       | Apps | Use                                                                                                            |
    | -------------------------------------------- | ---- | -------------------------------------------------------------------------------------------------------------- |
    | `InputOptionsOutput`                         | 12   | default layout for ciphers and codings: input, arrow with Options button, output; option cards go into the dialog |
    | `InputArrowOutput`                           | 2    | the same layout without the Options dialog (atbash, vernam)                                                    |
    | `useInputValues(initialValue?, direction?)`  | 14   | input as grapheme array plus direction; reads `?input=` and `?direction=`                                      |
    | `useAlgorithm({ handleEncrypt, handleDecrypt, params, error, ... })` | 14 | runs the algorithm throttled, filters by alphabet, shows warnings and errors in the output field |
    | `SendToCtoAppDialog`, `SendToCtoAppContext`  | 1    | only for apps outside the template; inside it, pass `sendToCtoAppValues`                                      |
    | `format-dialog/`                             | 0    | Format menu that the input/output fields already include (remove blanks, uppercase, blocks of five)                             |

    ## Option cards: `common/features/cto-gui-template/option-cards`

    | Export                                              | Apps | Use                                                                    |
    | --------------------------------------------------- | ---- | ---------------------------------------------------------------------- |
    | `useAlphabetCard(presets?)`, `ALPHABET_PRESET`      | 8    | alphabet option with presets (UPPERCASE, LOWERCASE, DIGITS, ...)       |
    | `useStringKeyCard`, `useStringKey`, `StringKey`     | 4    | text key with optional hex, integer or binary input                     |
    | `KeyOptionCard`                                     | 4    | card frame for a custom key: icon, title, reset button, header buttons |
    | `OptionCard`                                        | 4    | card frame for any other option (`icon`, `title`, `button`, `valueToBeCopied`) |
    | `useIntNumberKeyCard`, `useIntNumberKey`, `IntNumberKey` | 2 | integer key; `IntNumberKey` is also the standard bounded number input |
    | `useSelectKeyCard`, `useSelectKey`, `SelectKey`     | 1    | key chosen from a fixed list                                           |
    | `useKey`                                            | 0    | base state `{ key, setKey, resetKey }` that the key cards build on; use it for custom key hooks            |

    All key hooks read `?key=`, so an app with two keys needs its own parameter names.

    ## `common/components/`

    | Component                                                   | Apps | Use                                                                   |
    | ----------------------------------------------------------- | ---- | --------------------------------------------------------------------- |
    | `CustomCard`, `CollapsibleCard`                             | 16   | card with icon, title, header and footer elements                     |
    | `Link`, `ReadmeLink`, `LinkButton`                          | 12   | internal and external links; `ReadmeLink` opens the app's readme      |
    | `SimpleSelect`                                              | 10   | select from `items=[{ label, value }]` in one line                    |
    | `ErrorAlert` module: `NeutralAlert`, `InfoAlert`, `WarningAlert`, `ErrorAlert`, `SuccessAlert`, `LoadErrorAlert` | 9 | inline alerts; `closable` and `onClose` for dismissible hints |
    | `CustomDialog`                                              | 9    | dialog that can be pinned to the app sidebar                          |
    | `KaTeX` (`TeX`, `latex`)                                    | 8    | formulas                                                              |
    | `VisualizationCollapsible`                                  | 7    | show/hide wrapper for a visualization                                 |
    | `ResponsiveIconButton`, `ResponsiveResetButton`, `ResponsiveButton` | 5 | icon-only on small screens with tooltip; `ResponsiveResetButton` is the standard reset |
    | `InputOutputField`                                          | 4    | text field with menu (copy, format, reset, send) for apps without the template |
    | `LoadingAnimation`, `TableRowHeader`                        | 4    | loading spinner, row header cell                                      |
    | `CustomRadioGroup`, `FileInputField`, `Markdown`            | 3    | radio group, file upload, rendered Markdown                           |
    | `CustomCodeBlock`, `TabsContentActivity`, `TabMatrix`, `CarouselStepper`, `CustomCheckboxGroup`, `KeyLength`, `AlertDialog` | 1–2 | specialized; see `docs/development/components.md` |

    ## Hooks, functions and layout

    | Module                                                        | Apps | Use                                                             |
    | ------------------------------------------------------------- | ---- | --------------------------------------------------------------- |
    | `common/hooks/useLanguage`                                    | 22   | `"en"` or `"de"` in sub-components                              |
    | `common/layouts/CtoAppLayout/useCtoBreakpointValue`           | 12   | responsive values that respect the sidebar width                 |
    | `common/layouts/CtoAppLayout/sidebar-pinning/useCtoAppSidebar` | 9   | pin content to the app sidebar                                   |
    | `common/functions/random` (`shuffle`, `randomIntRange`, `chooseRandom`) | 6 | random values from `crypto.getRandomValues`             |
    | `common/functions/splitIntoGraphemes`                         | 5    | strings into grapheme arrays (emoji-safe)                         |
    | `common/features/python-editor`                               | 5    | Python version of the algorithm with editor and terminal         |
    | `common/hooks/useUrlParameter` (`useUrlParameter`, `useSyncUrlParameter`) | 4 | read a URL parameter once, or keep it in sync           |
    | `common/layouts/CtoAppLayout/CtoAppContext` (`useCtoAppContext`) | 4 | app data, e.g. change the title per variant (vigenere)          |
    | `common/functions/getTranslations`                            | 4    | titles in both languages, e.g. for the sidebar                    |
    | `common/features/tutorial`                                    | 2    | step-by-step tutorials (rsa-visual, kyber-tutorial)               |
    | `common/hooks/useLocalStorage`, `useStableValue`, `useAnimation`, `wasm/*` | 1–2 | specialized                                         |

    ## Chakra snippets: `chakra-ui/components/`

    Import these instead of the plain `@chakra-ui/react` parts where a snippet exists.

    | Snippet                                                          | Apps |
    | ---------------------------------------------------------------- | ---- |
    | `field`, `number-input`                                          | 9    |
    | `segmented-control` (2 to 4 choices), `tooltip`                  | 8    |
    | `toggle-tip` (`InfoTip` for a small (i) help)                    | 7    |
    | `accordion`, `checkbox`, `clipboard`, `radio`, `switch`          | 6    |
    | `toaster` (`toaster.info(...)` for automatic adjustments)        | 5    |
    | `color-mode`, `popover`, `slider`, `tag`                         | 4    |
    | `alert`, `empty-state`, `menu`, `progress`                       | 3    |
    | `radio-card` (options that need a description), `link-button`, `stat`, `stepper-input`, `data-list`, `blockquote` | 2 |

    CTO additions: `clipboard.tsx` exports `CtoResponsiveClipboardButton`;
    `alert.tsx` supports `closable` and `onClose`; `radio-card.tsx` exports
    `RadioCardItem` with `label`, `description` and `indicatorPlacement`.

    Icons come from `react-icons/fa6` (Font Awesome 6), e.g. `FaShuffle` for Random,
    `FaKey` for keys, `FaArrowRotateLeft` for reset.
    node_modules/next/dist/docs/02-pages/02-guides/static-exports.md
    node_modules/next/dist/docs/02-pages/03-building-your-application/03-data-fetching/02-get-static-paths.md
    node_modules/next/dist/docs/02-pages/04-api-reference/03-functions/get-static-paths.md
    146:        "name": "transposition",
    149:          "de": "Einfache Spalten\u00ADtransposition"
    155:        "icon": "transposition.svg",
    208:        "name": "railfence",
    217:        "icon": "railfence.svg",
    220:          { "name": "railfence", "title": "Railfence" },
    455:        "name": "transposition-analysis",
    457:          "de": "Analyse der einfachen Spalten\u00ADtransposition",
    461:          "de": "Brechen eines mit einer Spaltentransposition verschlüsselten Geheimtextes unter Verwendung des Hill-Climbing-Algorithmus",
    462:          "en": "Analyzing a ciphertext encrypted with a columnar transposition using a hill-climbing algorithm"
    464:        "icon": "transposition-analysis.svg",
    ctoapps/caesar/CaesarComponent.jsx:10:  useAlgorithm,
    ctoapps/caesar/CaesarComponent.jsx:100:  const { plaintext, ciphertext, warning } = useAlgorithm({
    ctoapps/kamasutra/useKamasutraKey.jsx:21:    generateRandom: "Generate random order",
    ctoapps/kamasutra/useKamasutraKey.jsx:27:    generateRandom: "Zufällige Reihenfolge erzeugen",
    ctoapps/kamasutra/useKamasutraKey.jsx:48:      if (key.length < 2) return translation.keyToShortErrorMsg
    ctoapps/kamasutra/useKamasutraKey.jsx:91:      <FaShuffle /> {translation.generateRandom}
    ctoapps/kamasutra/KamasutraComponent.jsx:5:  useAlgorithm,
    ctoapps/kamasutra/KamasutraComponent.jsx:46:  const { plaintext, ciphertext, warning } = useAlgorithm({
    ctoapps/caesar/CaesarVisualization.jsx:129:  const charAmount = alphabet.length
    ctoapps/caesar/CaesarVisualization.jsx:212:                {alphabet[mod(i + key, alphabet.length)]}
    100
    100
    ✓ • 12ms

## Assistant

How should the app handle plaintext shorter than 100 characters? Ciphertext would always require exactly 100 characters, and overlong input would show an error.

- Require exactly 100 characters in both directions (recommended). Preserve every character exactly.
- Pad short plaintext with X and show how many were added. Keep all 100 characters on decryption.

What should the row and column buttons do to the key?

- Use a separate practice mode on the same grid (recommended). Step through the entered key in key mode and try manual moves in practice mode.
- Let manual moves build the key. Switch to key playback to step through the resulting sequence.

## Activity

    $ sed -n '1,95p' node_modules/next/dist/docs/02-pages/03-building-your-application/03-data-fetching/02-get-static-paths.md
        sed -n '1,190p' 'pages/[lang]/cto/[ctoapp].jsx'
        sed -n '1,150p' ctoapps/kamasutra/useKamasutraKey.jsx
        sed -n '1,200p' common/features/cto-gui-template/useAlgorithm*
    ---
    title: getStaticPaths
    description: Fetch data and generate static pages with `getStaticPaths`. Learn more about this API for data fetching in Next.js.
    ---

    If a page has [Dynamic Routes](/docs/pages/building-your-application/routing/dynamic-routes) and uses `getStaticProps`, it needs to define a list of paths to be statically generated.

    When you export a function called `getStaticPaths` (Static Site Generation) from a page that uses dynamic routes, Next.js will statically prerender all the paths specified by `getStaticPaths`.

    ```tsx filename="pages/repo/[name].tsx" switcher
    import type {
      InferGetStaticPropsType,
      GetStaticProps,
      GetStaticPaths,
    } from 'next'

    type Repo = {
      name: string
      stargazers_count: number
    }

    export const getStaticPaths = (async () => {
      return {
        paths: [
          {
            params: {
              name: 'next.js',
            },
          }, // See the "paths" section below
        ],
        fallback: true, // false or "blocking"
      }
    }) satisfies GetStaticPaths

    export const getStaticProps = (async (context) => {
      const res = await fetch('https://api.github.com/repos/vercel/next.js')
      const repo = await res.json()
      return { props: { repo } }
    }) satisfies GetStaticProps<{
      repo: Repo
    }>

    export default function Page({
      repo,
    }: InferGetStaticPropsType<typeof getStaticProps>) {
      return repo.stargazers_count
    }
    ```

    ```jsx filename="pages/repo/[name].js" switcher
    export async function getStaticPaths() {
      return {
        paths: [
          {
            params: {
              name: 'next.js',
            },
          }, // See the "paths" section below
        ],
        fallback: true, // false or "blocking"
      }
    }

    export async function getStaticProps() {
      const res = await fetch('https://api.github.com/repos/vercel/next.js')
      const repo = await res.json()
      return { props: { repo } }
    }

    export default function Page({ repo }) {
      return repo.stargazers_count
    }
    ```

    The [`getStaticPaths` API reference](/docs/pages/api-reference/functions/get-static-paths) covers all parameters and props that can be used with `getStaticPaths`.

    ## When should I use getStaticPaths?

    You should use `getStaticPaths` if you’re statically prerendering pages that use dynamic routes and:

    - The data comes from a headless CMS
    - The data comes from a database
    - The data comes from the filesystem
    - The data can be publicly cached (not user-specific)
    - The page must be prerendered (for SEO) and be very fast — `getStaticProps` generates `HTML` and `JSON` files, both of which can be cached by a CDN for performance

    ## When does getStaticPaths run

    `getStaticPaths` will only run during build in production, it will not be called during runtime. You can validate code written inside `getStaticPaths` is removed from the client-side bundle [with this tool](https://next-code-elimination.vercel.app/).

    ### How does getStaticProps run with regards to getStaticPaths

    - `getStaticProps` runs during `next build` for any `paths` returned during build
    - `getStaticProps` runs in the background when using `fallback: true`
    - `getStaticProps` is called before initial render when using `fallback: blocking`
    /** Loader for CTO apps. Generates pages for each CTO app */
    // wraps components from cto app list into CtoAppLayout
    // uses dynamic imports, loads ctoapps.json

    import { access, constants } from "fs/promises"

    import { useMemo } from "react"
    import dynamic from "next/dynamic"

    import CtoAppLayout from "common/layouts/CtoAppLayout/CtoAppLayout"

    import ctoapplist from "common/data/ctoapps.json"

    export default function CtoAppPage(props) {
      const { ctoapp, componentBase, componentType } = props

      // import component specified in cto app list
      // note: the import path is built from props, so `dynamic()` cannot be hoisted
      // to module scope and needs to be called during render (see below)
      const CtoAppComponent = useMemo(
        () =>
          dynamic(() =>
            componentType === "jsx"
              ? import(`../../../ctoapps/${ctoapp.name}/${componentBase}.jsx`)
              : componentType === "tsx"
                ? import(`../../../ctoapps/${ctoapp.name}/${componentBase}.tsx`)
                : Promise.reject(
                    new Error(
                      `Invalid CTO Component '${ctoapp.component}'. Only JSX components are supported.`
                    )
                  )
          ),
        [ctoapp?.name, ctoapp?.component, componentBase, componentType]
      )

      // export component as page wrapped in cto layout
      // XXX passing the name as `key` to the layout forces a it to be re-created with the new `ctoapp`
      return (
        <CtoAppLayout key={ctoapp.name} ctoapp={ctoapp}>
          {/* eslint-disable-next-line react-hooks/static-components -- `CtoAppComponent` is a `next/dynamic` component for this app's import path, see above */}
          <CtoAppComponent {...props} />
        </CtoAppLayout>
      )
    }

    // generate paths for all cto apps from list
    export async function getStaticPaths() {
      const paths = []
      Array.from(["en", "de"]).forEach((lang) => {
        ctoapplist.forEach((ctoappCategory) => {
          ctoappCategory.items.forEach((ctoapp) => {
            paths.push({ params: { lang, ctoapp: ctoapp.name } })
          })
        })
      })
      return { paths, fallback: false }
    }

    // load cto app metadata as static props
    export async function getStaticProps({ params }) {
      // find cto app entry in cto app list
      const category = ctoapplist.find((ctoappCategory) =>
        ctoappCategory.items.some((ctoappItem) => ctoappItem.name === params.ctoapp)
      )
      const ctoappitem = category.items?.find(
        (ctoappItem) => ctoappItem.name === params.ctoapp
      )

      // TODO: We might want to limit the main entry component to a common name
      // like `MainComponent.jsx` or `App.tsx` (but don't yet make TypeScript mandatory)
      const componentType = ctoappitem.component?.endsWith(".jsx")
        ? "jsx"
        : ctoappitem.component?.endsWith(".tsx")
          ? "tsx"
          : null
      if (componentType !== "jsx" && componentType !== "tsx")
        throw new Error(
          `Invalid CTO Component '${ctoappitem.component}'. Only JSX components are supported.`
        )
      const componentBase = ctoappitem.component.substring(
        0,
        ctoappitem.component.lastIndexOf(".")
      )

      // TODO: Since the icon should have the same name as the app, we could remove
      // it from the data and check its existence at build-time
      const ctoapp = { ...ctoappitem, category: category.category?.[params.lang] }

      // map language specific values
      ctoapp.title = ctoapp.title?.[params.lang] || "CTO"
      ctoapp.description = ctoapp.description?.[params.lang]

      // check for language specific readme file
      ctoapp.hasReadme = await readmeFileExists(ctoapp.name, params.lang)
      ctoapp.readmeMeta = ctoapp.hasReadme
        ? await getReadmeMeta(ctoapp.name, params.lang)
        : null

      // note: title here sets title for cto app pages
      return {
        props: {
          ...params,
          ctoapp,
          title: ctoapp.title,
          description: ctoapp.description,
          componentBase,
          componentType,
        },
      }
    }

    // check whether readmes/readme.[lang].mdx file exists
    async function readmeFileExists(ctoappName, lang) {
      const fname = `${process.cwd()}/ctoapps/${ctoappName}/readmes/readme.${lang}.mdx`
      try {
        await access(fname, constants.F_OK)
        return true
      } catch {
        return false
      }
    }

    async function getReadmeMeta(ctoappName, lang) {
      const readme = await import(
        `ctoapps/${ctoappName}/readmes/readme.${lang}.mdx`
      )
      return readme.meta ?? null
    }

    // todo: is there the possibility to generate the component directly into the page's html?
    // currently it is generated into seperate chunks, which are then initialized client-side.
    // it would be cool if the component's inputs (for example) would be server generated html
    /** Custom key component for Kamasutra cipher */

    import { useCallback } from "react"
    import { Button, Code } from "@chakra-ui/react"

    import { FaShuffle } from "react-icons/fa6"

    import {
      KeyOptionCard,
      StringKey,
      useStringKey,
    } from "common/features/cto-gui-template/option-cards"

    import useLanguage from "common/hooks/useLanguage"
    import { shuffle } from "common/functions/random"

    import KamasutraAlgorithm from "./KamasutraAlgorithm"

    const translations = {
      en: {
        generateRandom: "Generate random order",
        keyToShortErrorMsg: "Key must at least be 2 characters long.",
        nonAlpCharsErrorMsg:
          'Key must consist of only characters from the alphabet. You can define the alphabet by clicking on the "Options" button.',
      },
      de: {
        generateRandom: "Zufällige Reihenfolge erzeugen",
        keyToShortErrorMsg: "Der Schlüssel muss mindestens 2 Zeichen lang sein.",
        nonAlpCharsErrorMsg:
          'Der Schlüssel darf nur aus Zeichen bestehen, die im Alphabet enthalten sind. Sie können das Alphabet einstellen, indem Sie auf "Optionen" klicken.',
      },
    }

    /**
     * Hook for including a customized StringKey component + validation
     *
     * @param {string[]} alphabet - alphabet used for validation and randomizing
     * @param {string} initialKey - overwrite the initial value (optional)
     */
    export default function useKamasutraKey(alphabet, initialKey) {
      const lang = useLanguage()
      const translation = translations[lang]

      // check if key is in the correct format
      const validateKey = useCallback(
        (key) => {
          // check if key is at least 2 characters long
          if (key.length < 2) return translation.keyToShortErrorMsg

          // check if all key characters are contained in the alphabet
          if (key.some((char) => !alphabet.includes(char)))
            return translation.nonAlpCharsErrorMsg

          // all checks passed
          return false
        },
        [translation, alphabet]
      )

      // use string key as base
      const { key, setKey, resetKey, keyError } = useStringKey({
        initialKey,
        validateKey,
      })

      // set key to shuffled alphabet on button click
      const handleShuffleBtnClick = useCallback(
        () => setKey(shuffle(alphabet).join("")),
        [alphabet]
      )

      // extend key by kamasutra visualization
      const twoRowsVisualization = (
        <Code display="block" p={3} mb={2} textAlign="center">
          <pre>
            {KamasutraAlgorithm.splitInTwoHalfs(key)
              .map((arr) => arr.join(""))
              .join("\n")}
          </pre>
        </Code>
      )

      // extend key by randomize button
      const randomizeButton = (
        <Button
          mt={2}
          onClick={handleShuffleBtnClick}
          size="sm"
          width="fit-content"
        >
          <FaShuffle /> {translation.generateRandom}
        </Button>
      )

      // create kamasutra key component
      const keyComponent = (
        <KeyOptionCard onResetBtnClick={resetKey} valueToBeCopied={key}>
          {!keyError && twoRowsVisualization}
          <StringKey value={key} onChange={setKey} error={keyError} />
          {randomizeButton}
        </KeyOptionCard>
      )

      // XXX `setKey` and `resetKey` must be a stable reference
      return { key, setKey, resetKey, keyComponent, keyError }
    }
    /** Hook for calculating `plaintext` and `ciphertext` */

    import { useThrottledCallback } from "use-debounce"

    import { useCallback, useMemo, useReducer, useRef } from "react"

    import useLanguage from "common/hooks/useLanguage"
    import useStableValue from "common/hooks/useStableValue"
    // uses `graphemer` to store unicode codeblocks instead of default utf-16
    // this enables the use of emojis and other languages
    import splitIntoGraphemes from "common/functions/splitIntoGraphemes"

    const translations = {
      en: {
        nonAlpCharsWarning:
          "There are characters in the input that aren't contained in the alphabet. These will be ignored. You can edit the alphabet by clicking on 'Options'.",
      },
      de: {
        nonAlpCharsWarning:
          "Es sind Zeichen in der Eingabe, die nicht im Alphabet enthalten sind. Diese werden ignoriert. Sie können das Alphabet einstellen, indem Sie auf 'Optionen' klicken.",
      },
    }

    function getInitialValue({ value, direction }) {
      if (direction === "encrypt") return { plaintext: value, ciphertext: [] }
      if (direction === "decrypt") return { plaintext: [], ciphertext: value }
    }

    /**
     * Hook that calls `handleEncrypt` or `handleDecrypt` when one of the
     * required parameters changes. Does internal memoization with `useRef` and `useMemo`.
     *
     * This is used for executing CTO app algorithms that use the GUI template.
     *
     * @param {(params) => Array<string>} handleEncrypt - Function to handle encryption
     * @param {(params) => Array<string>} handleDecrypt - Function to handle decryption
     *
     * @param {{ value, direction, alphabet=null, ... }} params - Parameters passed
     *   to `handleEncrypt` and `handleDecrypt`. Also used for memoization.
     *
     * @param {string|boolean=false} error - If set to something not falsey, the
     *   algorithm will not be ran and the string will be returned as an `Error`.
     *
     * @param {boolean=true} filterKey - Whether to filter out non-alphabet characters in the key
     *
     * @param {[]} useMemoParams - Additional parameters for memoization.
     *   These will not be passed to `handleEncrypt` and `handleDecrypt`.
     *
     * @returns {Object} containing two strings: `plaintext` and `ciphertext`
     */
    export default function useAlgorithm({
      handleEncrypt,
      handleDecrypt,
      params,
      removeEmptyElements = true,
      error = false,
      filterKey = true,
      useMemoParams = [],
    }) {
      const translation = translations[useLanguage()]
      const { value, direction, alphabet = null } = params

      // check for possible warnings
      const warning = useMemo(() => {
        // if the parameter `alphabet` is set -> check if value is fully contained
        if (alphabet != null) {
          // TODO: handle case where plaintext and ciphertext have different alphabets
          // TODO: allow ignoring whitespace as non-alphabet character
          if (value.some((char) => !alphabet.includes(char))) {
            return translation.nonAlpCharsWarning
          }
        }

        // no warning if everything is fine
        return false
      }, [translation, value, alphabet])

      const options = { filterKey, removeEmptyElements, wait: 250, leading: true }
      const throttledEncrypt = useThrottledHandler(handleEncrypt, options)
      const throttledDecrypt = useThrottledHandler(handleDecrypt, options)

      const flush = useCallback(() => {
        if (direction === "encrypt") throttledEncrypt.flush()
        else if (direction === "decrypt") throttledDecrypt.flush()
      }, [direction, throttledEncrypt, throttledDecrypt])

      // stable references when contents of `params` and `useMemoParams` don't change
      const stableParams = useStableValue(params)
      const extraDeps = useStableValue(useMemoParams)

      // internal handles for the plaintext and ciphertext values
      const dataRef = useRef(getInitialValue(params))

      // update callbacks which also trigger a re-render (if needed)
      const needsRefresh = useRef(false)
      const [_, forceUpdate] = useReducer((x) => {
        needsRefresh.current = false
        return x + 1
      }, 0)

      const setPlaintext = useCallback((value) => {
        dataRef.current.plaintext = value
        if (needsRefresh.current) forceUpdate()
      }, [])
      const setCiphertext = useCallback((value) => {
        dataRef.current.ciphertext = value
        if (needsRefresh.current) forceUpdate()
      }, [])

      // handle updating of internal plaintext and ciphertext values
      const prevDirection = useRef(direction)
      const update = useCallback(
        (params, error) => {
          const { direction, value } = params

          if (prevDirection.current !== direction) {
            // direction has changed, cancel any pending handler execution
            if (prevDirection.current === "encrypt") throttledEncrypt.cancel()
            else if (prevDirection.current === "decrypt") throttledDecrypt.cancel()

            prevDirection.current = direction
          }

          const data = dataRef.current
          if (direction === "encrypt") {
            data.plaintext = value
            if (error) data.ciphertext = new Error(error)
            else throttledEncrypt(params, setCiphertext)
          } else if (direction === "decrypt") {
            data.ciphertext = value
            if (error) data.plaintext = new Error(error)
            else throttledDecrypt(params, setPlaintext)
          }
        },
        [throttledEncrypt, throttledDecrypt]
      )

      // get current value of plaintext and ciphertext, update them when the inputs have changed
      const { plaintext, ciphertext } = useMemo(() => {
        const _unused = extraDeps // eslint-disable-line unused-imports/no-unused-vars

        // No need for `setPlaintext` or `setCiphertext` to trigger an additional
        // re-rerender before we actually return the updated values
        needsRefresh.current = false
        update(stableParams, error)

        try {
          return dataRef.current
          // If `setPlaintext` or `setCiphertext` is called after this point,
          // the unpacked value will be stale and needs to be refreshed by a rerender.
        } finally {
          // Mark as late as possible after returning `dataRef.current`,
          // but before unpacking its `plaintext` and `ciphertext` values.
          needsRefresh.current = true
        }
      }, [update, error, stableParams, extraDeps])

      return { plaintext, ciphertext, warning, flush }
    }

    /**
     * Function to wrap the execution of a handler function and throttle calls to it.
     *
     * Possible Errors will be catched and values will be memoized.
     */
    function useThrottledHandler(handler, options) {
      const { filterKey, removeEmptyElements, wait, ...throttleOptions } = options

      const runHandler = (params) => {
        const { value, key, alphabet } = params

        // filter out chars that are not in the alphabet
        let stripValue = value
        let stripKey = key
        if (alphabet && filterKey) {
          stripValue = value.filter((char) => alphabet.includes(char))
          if (Array.isArray(key)) {
            // only strip string keys (for if we might have number array keys in the future)
            if (key.every((char) => typeof char === "string"))
              stripKey = key.filter((char) => alphabet.includes(char))
          }
        }

        try {
          // run handler with params
          let result = handler({ ...params, value: stripValue, key: stripKey })
          if (typeof result === "string") result = splitIntoGraphemes(result)

          // filter out empty elements
          if (removeEmptyElements) result = result.filter((elem) => elem !== "")

          return result
        } catch (e) {
          // return the error so it'll be shown in `InputOptionsOutput.jsx`
          return new Error(e.message)
        }
      }

      return useThrottledCallback(
        (params, cb) => {
    ✓ • 0ms

## Activity

    $ sed -n '127,177p' common/data/ctoapps.json
        cat common/features/cto-gui-template/useInputValues*
        sed -n '1,130p' common/features/cto-gui-template/option-cards/string-key/useStringKey*
        cat common/functions/random.js
        cat common/components/VisualizationCollapsible.jsx
            "urlInputFields": [
              {
                "urlparam": "input",
                "title": { "en": "Input (Plaintext)", "de": "Eingabe (Klartext)" },
                "type": "text"
              },
              {
                "urlparam": "key",
                "title": { "en": "Key", "de": "Schlüssel" },
                "type": "number"
              },
              {
                "urlparam": "alphabet",
                "title": { "en": "Alphabet", "de": "Alphabet" },
                "type": "text"
              }
            ]
          },
          {
            "name": "transposition",
            "title": {
              "en": "Simple Columnar Transposition",
              "de": "Einfache Spalten\u00ADtransposition"
            },
            "description": {
              "en": "Cipher that rearranges characters using a table",
              "de": "Chiffre, die Zeichen anhand einer Tabelle umsortiert"
            },
            "icon": "transposition.svg",
            "component": "TranspositionComponent.jsx",
            "languages": ["Python"],
            "urlInputFields": [
              {
                "urlparam": "input",
                "title": { "en": "Input (Plaintext)", "de": "Eingabe (Klartext)" },
                "type": "text"
              },
              {
                "urlparam": "key",
                "title": { "en": "Key", "de": "Schlüssel" },
                "type": "text"
              },
              {
                "urlparam": "alphabet",
                "title": { "en": "Alphabet", "de": "Alphabet" },
                "type": "text"
              }
            ]
          },
          {
            "name": "monoalpha",
    /** Hook for storing input values of CTO GUI template */

    import { useCallback, useEffect, useEffectEvent, useState } from "react"

    import { useUrlParameters } from "common/layouts/PageLayout/PageContext"

    import useLanguage from "common/hooks/useLanguage"
    // uses `graphemer` to store unicode codeblocks instead of default utf-16
    // this enables the use of emojis and other languages
    import splitIntoGraphemes from "common/functions/splitIntoGraphemes"

    export const translations = {
      en: { initialValue: "TheQuickBrownFoxJumpsOverTheLazyDog" },
      de: { initialValue: "FranzJagtImKomplettVerwahrlostenTaxiQuerDurchBayern" },
    }

    /**
     * Hook for using a classic input value + direction
     *
     * @param {string} initialValue overwrite the initial value (optional)
     * @param {string} initialDirection overwrite the initial direction (optional)
     */
    export default function useInputValues(initialValue, initialDirection) {
      const translation = translations[useLanguage()]

      initialValue = initialValue ?? translation.initialValue
      initialDirection = initialDirection ?? "encrypt"

      // map initial string value to unicode array
      if (!Array.isArray(initialValue))
        initialValue = splitIntoGraphemes(initialValue)

      // state for input value and direction (encrypt/decrypt)
      const [{ value, direction }, setInputValues] = useState({
        value: initialValue,
        direction: initialDirection,
      })

      // map entered string value to unicode array
      const handleSetInputValues = useCallback(({ value, direction }) => {
        setInputValues((inputValues) => {
          const { value: oldValue, direction: oldDirection } = inputValues
          const oldValueStr = Array.isArray(oldValue) ? oldValue.join("") : oldValue

          const nextValue =
            value !== oldValueStr
              ? typeof value === "string"
                ? splitIntoGraphemes(value)
                : value
              : oldValue
          const nextDirection =
            direction !== oldDirection ? direction : oldDirection

          if (nextValue === oldValue && nextDirection === oldDirection)
            return inputValues

          return { value: nextValue, direction: nextDirection }
        })
      }, [])

      // update values from url
      const urlParameters = useUrlParameters()
      const handleUrlParmeterChange = useEffectEvent((urlInput, urlDirection) => {
        if (urlInput !== undefined || urlDirection !== undefined)
          handleSetInputValues({
            value: urlInput ?? value,
            direction: urlDirection ?? direction,
          })
      })
      useEffect(() => {
        const urlInput = urlParameters?.input
        const urlDirection = urlParameters?.direction
        handleUrlParmeterChange(urlInput, urlDirection)
      }, [urlParameters?.input, urlParameters?.direction])

      // XXX `setInputValues` must be a stable reference
      return { value, direction, setInputValues: handleSetInputValues }
    }
    zsh:3: no matches found: common/features/cto-gui-template/option-cards/string-key/useStringKey*
    cat: common/functions/random.js: No such file or directory
    import { useCallback } from "react"
    import { Collapsible } from "@chakra-ui/react"

    import CollapsibleTriggerButton from "common/components/CollapsibleTriggerButton"

    import useLanguage from "common/hooks/useLanguage"

    const translations = {
      en: { show: "Show visualization", hide: "Hide visualization" },
      de: { show: "Visualisierung anzeigen", hide: "Visualisierung ausblenden" },
    }

    /**
     * Reusable component for CTO app visualizations
     * Renders a show/hide Button and a Collapsible with the given children
     *
     * @param {boolean} initialOpen - Set to `false` to initially hide
     * @param {{show,hide}} captions - Object with `show` and `hide` strings to overwrite the default button caption
     * @param {JSX.Element} children - Content of the Collapsible
     * @param {any} props - All other props go to the Button
     *
     * @returns {JSX.Element}
     */
    export default function VisualizationCollapsible({
      initialOpen = true,
      captions = undefined,
      children,
      ...props
    }) {
      // define button captions
      const translation = translations[useLanguage()]
      const { show, hide } = captions ?? translation

      const labelFn = useCallback((isOpen) => (isOpen ? hide : show), [hide, show])

      // render component
      return (
        <Collapsible.Root defaultOpen={initialOpen}>
          <CollapsibleTriggerButton {...props}>{labelFn}</CollapsibleTriggerButton>
          <Collapsible.Content mt={2}>{children}</Collapsible.Content>
        </Collapsible.Root>
      )
    }
    ✓ • 0ms

## Assistant

Which characters should each grid cell accept?

- Printable ASCII, including spaces (recommended). Preserve case, digits, punctuation, and spaces exactly.
- Uppercase A–Z only. Show a validation error for other characters.
- Unicode code points, including accented letters and emoji. A combined symbol may occupy multiple cells.

## Activity

    $ rg --files common | rg 'useStringKey|IntNumberKey|random|CarouselStepper'
        rg -n 'category|Classic' common/data/ctoapps.json | head -15
        sed -n '1,150p' ctoapps/kamasutra/KamasutraComponent.jsx
        sed -n '1,85p' common/features/cto-gui-template/useAlgorithm.jsx | head -15
    common/functions/random.ts
    common/components/CarouselStepper.tsx
    common/features/cto-gui-template/option-cards/keys/useIntNumberKeyCard.jsx
    common/features/cto-gui-template/option-cards/keys/useStringKeyCard.jsx
    3:    "category": { "en": "Modern encryption", "de": "Moderne Verschlüsselung" },
    90:    "category": {
    383:    "category": {
    429:    "category": { "en": "Cryptanalysis", "de": "Kryptoanalyse" },
    519:    "category": { "en": "Codes", "de": "Codierung" },
    569:    "category": { "en": "Checks", "de": "Prüfen" },
    586:  { "category": { "en": "Games", "de": "Spiele" }, "items": [] },
    588:    "category": { "en": "Tools", "de": "Werkzeuge" },
    import { useMemo } from "react"

    import {
      InputOptionsOutput,
      useAlgorithm,
      useInputValues,
    } from "common/features/cto-gui-template"
    import { useAlphabetCard } from "common/features/cto-gui-template/option-cards"

    import { shuffle } from "common/functions/random"

    import KamasutraAlgorithm from "./KamasutraAlgorithm"
    import useKamasutraKey from "./useKamasutraKey"

    /**
     * CTO app component for the Kamasutra cipher
     */
    export default function KamasutraComponent() {
      // state for input + direction
      const { value, direction, setInputValues } = useInputValues()

      // state for alphabet
      const { alphabet, alphabetComponent, alphabetError } = useAlphabetCard()

      // state for custom kamasutra key
      const initialKey = useMemo(() => shuffle(alphabet).join(""), [alphabet])
      const { key, keyComponent, keyError } = useKamasutraKey(alphabet, initialKey)

      /** ------------------------------ */

      // check if input has an error
      const inputError = useMemo(() => false, [])

      // pass possible errors to gui template
      const error = inputError || keyError || alphabetError

      /** ------------------------------ */

      // handle when user wants to encrypt
      const handleEncrypt = (params) => KamasutraAlgorithm.encrypt(params)

      // handle when user wants to decrypt
      const handleDecrypt = (params) => KamasutraAlgorithm.decrypt(params)

      // call the algorithm (handles errors and memoization)
      const { plaintext, ciphertext, warning } = useAlgorithm({
        params: { value, direction, key, alphabet },
        handleEncrypt,
        handleDecrypt,
        error,
      })

      /** ------------------------------ */

      // use gui template for input/output + options
      return (
        <InputOptionsOutput
          direction={direction}
          onChange={setInputValues}
          plaintext={plaintext}
          ciphertext={ciphertext}
          warning={warning}
          sendToCtoAppValues={{ key, alphabet }}
        >
          {keyComponent}
          {alphabetComponent}
        </InputOptionsOutput>
      )
    }
    sed: can't read common/features/cto-gui-template/useAlgorithm.jsx: No such file or directory
    ✓ • 0ms

## Activity

    $ cat common/features/cto-gui-template/option-cards/keys/useStringKeyCard.jsx
        sed -n '1,155p' common/features/cto-gui-template/option-cards/keys/useIntNumberKeyCard.jsx
        cat common/functions/random.ts
        sed -n '88,101p' common/data/ctoapps.json
    import { useCallback, useMemo } from "react"
    import { Alert, Field, Input } from "@chakra-ui/react"

    import useTextTypeSelect from "common/features/cto-gui-template/useTextTypeSelect"

    import useLanguage from "common/hooks/useLanguage"
    import useUrlParameter from "common/hooks/useUrlParameter"
    import { convertValue } from "common/functions/encodeStrings"
    import { containsNonPrintableChars } from "common/functions/inputValidation"
    import splitIntoGraphemes from "common/functions/splitIntoGraphemes"

    import KeyOptionCard from "./KeyOptionCard"
    import useKey from "./useKey"

    const translations = {
      en: {
        errorMsg: "Key must be at least 1 character",
        nonAlpCharsErrorMsg:
          'Key must consist of only characters from the alphabet. You can define the alphabet by clicking on the "Options" button.',
        warningMsg: "Contains non-printable characters",
      },
      de: {
        errorMsg: "Schlüssel muss mindestens 1 Zeichen lang sein",
        nonAlpCharsErrorMsg:
          'Der Schlüssel darf nur aus Zeichen bestehen, die im Alphabet enthalten sind. Sie können das Alphabet einstellen, indem Sie auf "Optionen" klicken.',
        warningMsg: "Enthält nicht-druckbare Zeichen",
      },
    }

    const defaultProps = {/* empty */}

    /**
     * String Key Component
     *
     * Will be used in CTO apps that need Strings as key. Should be wrapped in a component that
     * provides `value` and `onChange`.
     * @see {@link useStringKey}
     * @see {@link useStringKeyCard}
     *
     * @param {string | string[]} value - The key value
     * @param {(key: number) => void} onChange - Change handler for the key value
     * @param {boolean=true} isEnabled - Whether this key input can be changed
     * @param {boolean | string} error - An optional error message to annotate an invalid value
     * @param {object} formProps - Additional props to pass to the FormControl component
     * @param {object} inputProps - Additional props to pass to the Input component
     */
    export function StringKey({
      value,
      onChange = () => {},
      isEnabled = true,
      error,
      formProps = defaultProps,
      inputProps = defaultProps,
    }) {
      const strValue = useMemo(
        () => (Array.isArray(value) ? value.join("") : value),
        [value]
      )

      return (
        <Field.Root {...formProps} invalid={!!error}>
          <Input
            value={strValue}
            onChange={(e) => onChange(e.target.value)}
            {...inputProps}
            disabled={!isEnabled}
          />
          <Field.ErrorText>{error}</Field.ErrorText>
        </Field.Root>
      )
    }

    // make default value accessable
    StringKey.defaultProps = { value: "abcde" }

    /**
     * Properties of the {@link useStringKey} hook
     * @typedef {Object} StringKeyOptions
     *
     * @property {string | string[] | undefined} initialKey - Overwrite the initial value (optional)
     *                                                        will be overwritten by url parameters
     * @property {((string[]) => boolean | string) | undefined} validateKey - Callback to validate the key (optional)
     *                                                                        should return a custom error message or `false` if the key is valid
    }

    /**
     * Return value of {@link useStringKey}
     * @typedef {Object} StringKey
     *
     * @property {any} key - The key
     * @property {(key: any) => void} setKey - Callback to update the internal key value
     * @property {() => void} resetKey - Callback to reset the internal key to the initial value
     * @property {boolean | string} keyError - Optional error message iff the key is invalid
     */

    /**
     * Hook for managing a string key
     *
     * Uses `graphemer` to store unicode codeblocks instead of default utf-16.
     * This enables the use of emojis and other languages
     * @see {@link StringKey}
     * @see {@link useStringKeyCard}
     *
     * @param {StringKeyOptions} props
     * @returns {StringKey} Key state with update/reset callbacks
     */
    export function useStringKey({ initialKey, validateKey }) {
      const lang = useLanguage()
      const translation = translations[lang]

      // use default key hook
      const { key, setKey, resetKey } = useKey(() => {
        initialKey = initialKey ?? StringKey.defaultProps.value
        // if already array, assume correct format
        if (Array.isArray(initialKey)) return initialKey
        // map initial string value to unicode array
        else return splitIntoGraphemes(initialKey)
      })

      // map entered string value to unicode array
      const handleSetKey = useCallback((key) => {
        setKey((oldKey) => {
          const oldKeyStr = Array.isArray(oldKey) ? oldKey.join("") : oldKey
          if (key === oldKeyStr) return oldKey

          return typeof key === "string" ? splitIntoGraphemes(key) : key
        })
      }, [])

      // update key from url
      useUrlParameter("key", handleSetKey)

      // state for error messages
      const keyError = useMemo(() => {
        // validate string key
        const isError = key?.length < 1

        // return error message, custom validation result, or false
        return isError
          ? translation.errorMsg
          : typeof validateKey === "function"
            ? validateKey(key)
            : false
      }, [translation, key, validateKey])

      // XXX `setKey` and `resetKey` must be a stable reference
      return { key, setKey: handleSetKey, resetKey, keyError }
    }

    /**
     * Convenience hook for including the {@link StringKey} card + validation
     *
     * @param {string?} initialKey - overwrite the initial value (optional)
     *                               will be overwritten by url parameters
     *
     * @param {string} valueType - text/hex/int/bin what type we calculate on
     *                              defaults to text
     *
     * @param {boolean} enableTypeSwitching - Set to false if you don't want to switch between
     *                                        types like text/hex/int/bin. Useful for codings
     *
     * @param {string[]} alphabet - Optional. If it's set, the key will be checked for if it
     *                              is fully contained in the alphabet.
     *
     * @returns An object containing the key, update functions, a card compoment for display, and an
     *          (optional) error message
     */
    export default function useStringKeyCard(
      initialKey,
      valueType,
      enableTypeSwitching = true,
      alphabet = null
    ) {
      const translation = translations[useLanguage()]

      // check if key is in the correct format
      const validateKey = useCallback(
        (key) => {
          // check if all key characters are contained in the alphabet
          if (alphabet && alphabet.length > 0) {
            if (key.some((char) => !alphabet.includes(char)))
              return translation.nonAlpCharsErrorMsg
          }

          // all checks passed, return no error message
          return false
        },
        [alphabet, translation]
      )

      const { key, setKey, resetKey, keyError } = useStringKey({
        initialKey,
        validateKey,
      })

      const { typeSelect, printValue, handleOnChange, currentType } =
        useTextTypeSelect(key, valueType, setKey, enableTypeSwitching)

      // show warning when there are non-printable characters
      const hasNonPrintableChars =
        currentType === "text" &&
        containsNonPrintableChars(convertValue(key, valueType, "text"))

      const stringKeyComponent = (
        <KeyOptionCard
          onResetBtnClick={resetKey}
          valueToBeCopied={printValue}
          headerElems={typeSelect}
        >
          <StringKey
            value={printValue}
            onChange={handleOnChange}
            error={keyError}
          />

          {!!hasNonPrintableChars && (
            <Alert.Root status="warning" rounded="md" mt={2}>
              <Alert.Indicator />
              <Alert.Description>{translation.warningMsg}</Alert.Description>
            </Alert.Root>
          )}
        </KeyOptionCard>
      )

      // XXX `setKey` and `resetKey` must be a stable reference
      return { key, setKey, resetKey, stringKeyComponent, stringKeyError: keyError }
    }
    import { useCallback, useMemo } from "react"
    import { Field } from "@chakra-ui/react"

    import {
      NumberInputField,
      NumberInputRoot,
    } from "chakra-ui/components/number-input"

    import useLanguage from "common/hooks/useLanguage"
    import useUrlParameter from "common/hooks/useUrlParameter"

    import KeyOptionCard from "./KeyOptionCard"
    import useKey from "./useKey"

    const translations = {
      en: { errorMsg: "Key is out of bound" },
      de: { errorMsg: "Schlüssel ist außerhalb des erlaubten Bereichs" },
    }

    /** Integer Numeric Key Component
     *
     * Will be used in CTO apps that need Integers as key. Should be wrapped in a component that
     * provides `value` and `onChange`.
     * @see {@link useIntNumberKey}
     * @see {@link useIntNumberKeyCard}
     *
     * @param {string | number} value - The integer key
     * @param {(key: number) => void} onChange - Change handler for the key value
     * @param {number} minVal - The smallest number allowed as key
     * @param {number} mavVal - The largest number allowed as key
     * @param {boolean=true} isEnabled - Whether this key input can be changed
     * @param {boolean | string} error - An optional error message to annotate an invalid value
     */
    export function IntNumberKey({
      value,
      onChange = () => {},
      minVal,
      maxVal,
      isEnabled = true,
      error,
      ...props
    }) {
      // TODO: Might need some debouncing and internal checks while entering numbers
      //       e.g. entering a "-" will fail validation and result in NaN
      // input value change handler
      const handleChange = useCallback(
        (newValue) => {
          // if new value is defined -> parse it as integer
          if (newValue.length > 0) newValue = parseInt(newValue)

          // pass new value up to calling component
          onChange(newValue)
        },
        [onChange]
      )

      return (
        <Field.Root invalid={!!error}>
          <NumberInputRoot
            {...props}
            allowMouseWheel
            value={value}
            onValueChange={(e) => handleChange(e.value)}
            min={minVal}
            max={maxVal}
            disabled={!isEnabled}
            width="full"
          >
            <NumberInputField />
          </NumberInputRoot>
          <Field.ErrorText>{error}</Field.ErrorText>
        </Field.Root>
      )
    }

    const defaultMinVal = -Infinity
    const defaultMaxVal = Infinity

    // make default props accessible
    IntNumberKey.defaultProps = {
      value: 1,
      minVal: defaultMinVal,
      maxVal: defaultMaxVal,
    }

    // define validation function
    IntNumberKey.validate = (
      val,
      minVal = defaultMinVal,
      maxVal = defaultMaxVal
    ) => {
      // check if key is integer number
      if (!Number.isInteger(val)) return false

      // check if key is between minVal and maxVal
      return val >= minVal && val <= maxVal
    }

    /**
     * Return value of {@link useIntNumberKey}
     * @typedef {Object} IntNumberKey
     *
     * @property {any} key - The key
     * @property {(key: any) => void} setKey - Callback to update the internal key value
     * @property {() => void} resetKey - Callback to reset the internal key to the initial value
     * @property {boolean | string} keyError - Optional error message iff the key is invalid
     */

    /**
     * Hook for managing an integer numeric key
     *
     * @see {@link IntNumberKey}
     * @see {@link useIntNumberKeyCard}
     *
     * @param {string?} initialKey - overwrite the initial value (optional)
     *                               will be overwritten by url parameters
     * @returns {IntNumberKey} Key state with update/reset callbacks
     */
    export function useIntNumberKey(initialKey) {
      const lang = useLanguage()
      const translation = translations[lang]

      // use default key hook
      const { key, setKey, resetKey } = useKey(
        initialKey ?? IntNumberKey.defaultProps.value
      )

      // parse entered key to integer value
      const handleSetKey = useCallback((key) => {
        setKey(parseInt(key))
      }, [])

      // update key from url
      useUrlParameter("key", handleSetKey)

      // state for error messages
      const keyError = useMemo(() => {
        // TODO: Min- and Max-value are only accessible in the component itself
        // validate int number key
        const isError = !IntNumberKey.validate(key)

        // return error message or false
        return isError ? translation.errorMsg : false
      }, [translation, key])

      // XXX `setKey` and `resetKey` must be a stable reference
      return { key, setKey, resetKey, keyError }
    }

    /**
     * Convenience hook for including a simple {@link IntNumberKey} card + validation
     *
     * @param {string?} initialKey - overwrite the initial value (optional)
     *                               will be overwritten by url parameters
     * @returns An object containing the key, update functions, a card compoment for display, and an
    // Utility functions to generate numbers from random bits/bytes
    // ----------------------------------------------------------------------------

    /** Generate a number with `n` random bits. */
    function getRandomBits(n: number) {
      if (n < 0) throw new RangeError("number of bits must be non-negative")
      else if (n > 52)
        throw new RangeError("Numbers can only contain up to 52 bits")

      // Generate random bytes to fill n bits
      const numBytes = Math.ceil(n / 8)
      const buf = new Uint8Array(numBytes)
      global.crypto.getRandomValues(buf)

      // Trim excess bits
      const x = buf.reduce((acc, byte) => ((acc << 8) | byte) >>> 0, 0)
      return x >>> (numBytes * 8 - n)
    }

    // Random Integer generation
    // ----------------------------------------------------------------------------

    /** Generate a random integer in range [0, n). */
    export function randomIntBelow(n: number) {
      if (n <= 0) return 0

      const nInt = Math.floor(n)
      if (!Number.isSafeInteger(nInt))
        throw new RangeError(`n = ${n} is too large for an integer`)

      const bitLength = Math.log2(nInt)
      let result: number

      do {
        result = getRandomBits(bitLength)
      } while (result >= nInt)

      return result
    }

    /** Genrate a random integer in range [start, stop). */
    export function randomIntRange(start: number, stop: number) {
      const iStart = Math.floor(start)
      if (!Number.isSafeInteger(iStart))
        throw new RangeError(`start = ${start} is too large for an integer`)

      const iStop = Math.floor(stop)
      if (!Number.isSafeInteger(iStop))
        throw new RangeError(`stop = ${stop} is too large for an integer`)

      const width = iStop - iStart
      return iStart + randomIntBelow(width)
    }

    // Array utilities
    // ----------------------------------------------------------------------------

    /** Choose a random element from `sequence` */
    export function chooseRandom(sequence: unknown[]) {
      return sequence[randomIntBelow(sequence.length)]
    }

    /** Shuffle all elements in `sequence` */
    export function shuffle(sequence: unknown[]) {
      const result = Array.from(sequence)

      for (let i = sequence.length - 1; i > 0; --i) {
        // pick a random element in range [0, i] to swap with current element at index i
        const j = randomIntBelow(i + 1)
        // swap picked element with current element
        const current = result[i]
        result[i] = result[j]
        result[j] = current
      }

      return result
    }

    // Utilities
    // ----------------------------------------------------------------------------

    /** Generate a random 28-bit ID (7-digit hex-string) */
    export function genRandomId() {
      const idValue = getRandomBits(28)
      return idValue.toString(16).padStart(7, "0")
    }
      },
      {
        "category": {
          "en": "Historical encryption",
          "de": "Historische Verschlüsselung"
        },
        "items": [
          {
            "name": "atbash",
            "title": { "en": "Atbash", "de": "Atbash" },
            "description": {
              "en": "Simple monoalphabetic substitution cipher originally used on the Hebrew alphabet",
              "de": "Einfache lineare Chiffre, ursprünglich für das hebräische Alphabet verwendet"
            },
    ✓ • 0ms

## Assistant

I verified that the supplied key produces the exact ciphertext and that reversing and inverting its moves recovers the plaintext. The existing registry can expose both language routes through the standard CTO page.

## Plan

# Crypto Box CTO app

## Summary

Add Crypto Box at `/en/cto/cryptobox/` and `/de/cto/cryptobox/`. Open with the supplied plaintext and key so learners can compare the ciphertext with the grid, follow each shift, and see how reversing the order and direction recovers the plaintext. [Crypto Box reference](https://www.ciphermachinesandcryptology.com/en/cryptobox.htm)

## Cipher and key controls

- Implement and test the pure cipher in `CryptoBoxAlgorithm.js`. Fill a 10×10 grid row by row, rotate the selected row or column by one cell with wraparound, and read the result row by row. Decryption reverses the move sequence and swaps `L` with `R` and `U` with `D`. Use the same move function for the cipher and visualization.
- Parse whitespace-separated moves, accepting `0L`–`9L` and `0R`–`9R` for rows and `AU`–`JU` and `AD`–`JD` for columns. Accept lowercase key letters and normalize them for playback. Show localized errors for an empty key or invalid token, and suppress the result while the input or key is invalid.
- Reuse `InputOptionsOutput` and follow Kamasutra’s editable key card with copy, reset, and Random controls. Add a random move count from 1 to 100, defaulting to 10. Use the shared random helper and exclude the immediate inverse of the previous move when generating a key. Support the standard `input`, `key`, and `direction` URL parameters.

## Interactive grid

- Follow Caesar’s `VisualizationCollapsible`, initially open. In key playback, provide Previous, Next, and Restart controls. Show the step number and move, and highlight the affected row or column. In decryption, display the reversed, inverted moves as they are applied. The last step must match the output field.
- In practice mode, let learners select a row or column and shift it with two labeled direction buttons. Start from the input grid, show the last move, and provide Reset. Keep the controls outside the grid so they remain usable at 375 px. Use localized accessible names, visible keyboard focus, and semantic colors.
- Restart playback and practice when the input, key, or cipher direction changes. Show a validation hint in place of the grid when the input cannot fill it.

## Registration and verification

- Register `cryptobox` under Historical encryption beside Simple Columnar Transposition. Add a grid-and-arrows SVG icon and matching English and German readmes covering the key syntax, wraparound, inverse moves, and controls. The German UI and readme use formal “Sie.”
- Run colocated Jest tests for both directions of the supplied vector, all four wraparound directions, mixed-move round trips, and invalid input and keys. Run ESLint and Prettier on the changed files.
- Verify both routes at 375, 768, and 1280 px in light and dark mode. Check for horizontal overflow, verify keyboard and touch controls, open both readmes, and exercise playback, practice reset, random generation, URL loading, and recovery from invalid input.

## Defaults pending your choices

- Require exactly 100 printable ASCII characters in both directions, preserving case, digits, punctuation, and spaces. Show a localized error for unsupported characters or an incorrect length.
- Use a dedicated practice mode. Manual shifts change the practice grid only. The entered key controls playback and the output field.

## User

> How should the app handle plaintext shorter than 100 characters? Ciphertext would always require exactly 100 characters, and overlong input would show an error.

If the input is too short, pad with "X" but only internally, same with too long input, truncate it but only internally, don't change the users input field.

## Plan

# Crypto Box CTO app

## Summary

Add Crypto Box at `/en/cto/cryptobox/` and `/de/cto/cryptobox/`. Open with the supplied plaintext and key so learners can follow the shifts, compare the final grid with the ciphertext, and see how inverse moves recover the starting grid. [Crypto Box reference](https://www.ciphermachinesandcryptology.com/en/cryptobox.htm)

## Cipher and key controls

- Prepare exactly 100 grid cells in either direction. Append uppercase `X` characters to short input, including empty input, and use the first 100 characters of long input. Preserve the full text in the editable field. Show a localized notice with the number of characters padded or omitted. Return all 100 result characters, including any trailing `X` characters.
- Implement the pure cipher in `CryptoBoxAlgorithm.js`. Load and read the grid row by row. Each move rotates its row or column by one cell with wraparound. Decryption reverses the move sequence and swaps `L` with `R` and `U` with `D`. Share input preparation and move logic between the cipher and visualization.
- Accept whitespace-separated moves with rows `0`–`9` and directions `L` or `R`, or columns `A`–`J` and directions `U` or `D`. Accept lowercase key letters and normalize them for playback. Show localized errors for empty or malformed keys and suppress the result until the key is valid.
- Reuse `InputOptionsOutput` and follow Kamasutra’s editable key card with copy, reset, and Random controls. Allow 1–100 generated moves with a default of 10. Use the shared random helper and exclude the immediate inverse of the previous move when generating a key. Support `input`, `key`, and `direction` URL parameters.

## Interactive grid

- Follow Caesar’s initially open `VisualizationCollapsible`. Provide Previous, Next, and Restart controls in playback. Show progress and the current move, highlight the affected row or column, and display the actual inverse sequence in decryption. Verify that the final grid matches the output.
- Provide a practice mode with a row or column selector, two direction buttons, the last move, and Reset. Start both modes from the internally prepared grid. Practice moves affect only the grid. The entered key drives playback and output.
- Restart playback and practice when the input, key, or direction changes. Place touch controls outside the grid so they fit at 375 px. Use localized accessible names, visible keyboard focus, and semantic colors.

## Registration and verification

- Register `cryptobox` under Historical encryption beside Simple Columnar Transposition. Add a grid-and-arrows SVG icon and matching English and German readmes. Explain the internal padding and truncation, key syntax, wraparound, inverse moves, and controls. Use formal “Sie” in German.
- Run colocated Jest tests for the supplied vector in both directions, all four wraparound directions, mixed-move round trips, key validation, and input preparation at lengths 0, 99, 100, and 101. Check that decryption preserves trailing `X` characters. Run ESLint and Prettier on changed files.
- Check both language routes at 375, 768, and 1280 px in light and dark mode. Verify that padding and truncation notices appear without editing the text field, the grid matches the output, keyboard and touch controls work, and the page has no horizontal overflow. Exercise direction changes, random key generation, practice reset, URL loading, and both readmes.

## Default assumptions

- Accept printable ASCII in the portion of the input used by the cipher. Preserve case, digits, punctuation, and spaces. Show a localized error if any of the retained characters are unsupported.
- Keep manual shifts in a dedicated practice mode.

## User

Regarding your question from before: Accept all input characters. The row and column buttons should build the key, no practive mode.

## Plan

# Crypto Box CTO app

## Summary

Add Crypto Box at `/en/cto/cryptobox/` and `/de/cto/cryptobox/`. Load the supplied example by default. Learners can build a key by shifting the grid, replay its moves, and see how decryption reverses them. [Crypto Box reference](https://www.ciphermachinesandcryptology.com/en/cryptobox.htm)

## Cipher and key controls

- Treat each Unicode code point as one cell, including spaces, line breaks, accented letters, and emoji. A combined symbol can span multiple cells. In both directions, pad short input with uppercase `X` and use the first 100 cells of long input. Preserve the editable input and show a localized notice with the number of cells padded or omitted. Return all 100 cells, including trailing `X` characters.
- Implement row-major loading and reading in `CryptoBoxAlgorithm.js`. Rotate the selected row or column by one cell with wraparound. For decryption, reverse the move sequence and invert each direction. Share the input preparation and move logic with the visualization.
- Parse whitespace-separated row moves (`0`–`9` with `L` or `R`) and column moves (`A`–`J` with `U` or `D`). Accept lowercase key letters and normalize them for playback. Show localized errors for empty or malformed keys and suppress the result until the key is valid.
- Reuse `InputOptionsOutput` and Kamasutra’s editable key card pattern. Include copy, reset to the example key, and random generation for 1–100 moves, defaulting to 10. Use the shared random helper and exclude immediate inverse pairs from generated keys. Support the standard `input`, `key`, and `direction` URL parameters.

## Interactive grid

- Follow Caesar’s initially open `VisualizationCollapsible`. Provide Start, Previous, Next, and End controls. Show the step count and applied move, and highlight its row or column. Playback follows the actual sequence for the selected direction. The final grid matches the output field.
- Use one grid for playback and key building. At the final step, selecting a row or column and pressing a direction button applies the visible shift, updates the key, and advances playback to the new final step. In encryption, append the selected move. In decryption, prepend its inverse to the stored key so the selected move runs last in the inverse sequence. During earlier steps, show a hint to go to End to add a move.
- Provide a Clear Key action to start building from the prepared input grid. Keep that grid and the shift buttons available for the first move. Disable shift buttons for malformed keys until the user edits or clears the key. Return playback to Start after input edits, direct key edits, random generation, or direction changes.
- Keep the selector and shift buttons outside the grid so they remain usable at 375 px. Give whitespace visible cell markers and keep long or wide glyphs within their cells. Use semantic colors, localized accessible names, and visible keyboard focus.

## Registration and verification

- Register `cryptobox` under Historical encryption beside Simple Columnar Transposition. Add a grid-and-arrows SVG icon and matching English and German readmes. Cover character counting, padding and truncation, key syntax, wraparound, key building, and decryption. Use formal “Sie” in German.
- Run colocated Jest tests for the supplied vector in both directions, all four wraparound directions, inverse move order, malformed keys, and lengths 0, 99, 100, and 101. Cover spaces, line breaks, emoji, and combining marks, and verify that decryption preserves trailing `X` characters. Run ESLint and Prettier on the changed files.
- Check both language routes at 375, 768, and 1280 px in light and dark mode. Verify that the field preserves the original input, notices reflect the prepared grid, manual moves update the key correctly in both directions, and the last playback step matches the output. Exercise keyboard and touch controls, random generation, URL loading, and both readmes.

## User

Do you want to show two separate grids at once? This is not wanted. Show only one grid.

## Plan

# Crypto Box CTO app

## Summary

Add Crypto Box at `/en/cto/cryptobox/` and `/de/cto/cryptobox/`. Load the supplied example by default. Display exactly one 10×10 grid that updates in place as learners step through the key or add moves. The standard text fields show the input and result. [Crypto Box reference](https://www.ciphermachinesandcryptology.com/en/cryptobox.htm)

## Cipher and key controls

- Treat each Unicode code point as one cell, including spaces, line breaks, accented letters, and emoji. A combined symbol can span multiple cells. In either direction, pad short input internally with `X` and use the first 100 cells of long input. Preserve the editable text, show how many cells were added or omitted, and return all 100 result cells.
- Implement row-by-row loading and reading in `CryptoBoxAlgorithm.js`. Rotate the selected line by one cell with wraparound. Decrypt by reversing the move order and inverting each direction. Share input preparation and shift logic between the cipher and grid.
- Parse whitespace-separated moves using `0`–`9` with `L` or `R` for rows and `A`–`J` with `U` or `D` for columns. Accept lowercase key letters and normalize them for playback. Show localized errors for empty or malformed keys and suppress the result until the key is valid.
- Reuse `InputOptionsOutput` and Kamasutra’s editable key card pattern. Include copy, reset to the example key, and random generation for 1–100 moves, defaulting to 10. Use the shared random helper and exclude immediate inverse pairs from generated keys. Support `input`, `key`, and `direction` URL parameters.

## Grid interaction

- Use Caesar’s initially open `VisualizationCollapsible`. Start, Previous, Next, and End change the state shown in the single grid. Show the step count and applied move, and highlight the affected line. The final step matches the text output.
- At End, the row and column shift buttons apply a move to the displayed grid and update the same editable key. Encryption appends the selected move. Decryption prepends its inverse to the stored key so the selected move runs last during decryption. At earlier steps, show a hint to go to End to add a move.
- Add Clear Key so learners can build from the starting grid. Keep the shift buttons available for the first move and disable them for malformed keys until the key is edited or cleared. Return playback to Start after input edits, direct key edits, random generation, or direction changes.
- Place the row or column selector and shift buttons outside the grid for touch use at 375 px. Mark whitespace visibly, contain wide glyphs within cells, and use localized accessible names, visible focus, and semantic colors.

## Registration and verification

- Register `cryptobox` under Historical encryption beside Simple Columnar Transposition. Add a grid-and-arrows SVG icon and matching English and German readmes covering character counting, padding and truncation, key syntax, wraparound, playback, and key building. Use formal “Sie” in German.
- Run colocated Jest tests for the supplied vector in both directions, all four wraparound directions, inverse move order, malformed keys, and input lengths of 0, 99, 100, and 101. Cover spaces, line breaks, emoji, combining marks, and preservation of trailing `X` characters. Run ESLint and Prettier on changed files.
- Check both language routes at 375, 768, and 1280 px in light and dark mode. Verify that exactly one grid is visible during playback and key building, the original text field stays intact, manual moves update the key in both directions, and the last step matches the output. Exercise keyboard and touch controls, random generation, URL loading, and both readmes.
