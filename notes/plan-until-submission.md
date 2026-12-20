# Plan until submission (written Friday 2026-12-18)

- Deadline: **Wednesday 2026-12-23**. Hand-in planned for Tuesday or Wednesday.
- The copy shop can print **Monday to Wednesday** (already called).
- Chapters 1–4 are backed by the supervisor: skim them for consistency only. Read chapters 5–7, the appendix and the abstracts carefully (pages 45–86 plus abstracts and appendix, about 42 pages).
- The detailed list of open todos is in [chapter6-cutdowns-and-todos.md](chapter6-cutdowns-and-todos.md). This file is the schedule plus the formal points.
- Claude does no todos on its own; only when asked.

## Schedule

### Friday (today): todos and decisions

- [x] Quick factual todos (Codex subscription or API key, OpenCode plan agent, context windows, Qwen model card, compactions in run 4, token sources, questions missing from the logs). ~2–3 h
- [x] token sources for claude
- [x] Spreadsheet fixes (run 8 branch and command; Legend: abort budget and "Done" definition)
- [x] Decisions:
  - chapter 6 cuts (Option A for 6.4 or not) (Probably not)
  - which figures, if any (maybe icons + screenshots of the apps, i/o token usages, dot plot of the scores)
  - blinding check: run it or drop it (dropped)
  - run 4, prompt 2 classification (prompt 2 deleted)
  - appendix line breaks: break points or spaces (compare how it looked before)
- [ ] Judgment todos, where already clear:
  - which results you would merge (done)
  - share of correct AI comments
  - guidelines in chapter 7
  - merging the setup into CTO
- [x] Formal setup (see the section "Formal points" below): Chicago style, et al. in the bibliography, a short AI-usage table
- [x] Check the formal requirements of the Prüfungsordnung or examination office: number of printed copies, binding, signed declaration, contents and format of the digital copy (USB stick, PDF/A?) (Max 120 S., 2 Exemplare)

### Saturday: apply

- [x] Apply the chosen chapter 6 cuts
- [x] Make the chosen figure(s), at most the screenshot grid if time is short
- [x] Fill in the AI-usage table and the declaration in main.tex
- [x] Remaining verify/cite todos in chapters 2–3 (7 items) and the chapter 4 todos that the runs now answer
- [x] Commit

### Sunday: read

- [ ] Careful read of chapters 5, 6 and 7, the appendix and both abstracts, start to finish. **Only mark changes; don't fix while reading.**
- [ ] Afternoon: skim chapters 1–4 for consistency with 5–7 (numbers, run IDs, agent versions, references to the setup)
- [ ] Revise the abstracts once chapter 6 is final

### Monday: fix and freeze

- [ ] Apply all marked changes
- [ ] Final checks:
  - no `\todo` left; empty or remove the `\todo` definition in main.tex
  - no "??" and no undefined references or citations
  - overfull boxes
  - numbers consistent between chapters 5, 6, 7 and the abstracts
  - writing rules: no "I" except personal observations, no exact dates in prose, no stacked headings, articles before acronyms, "context file"
  - list of tables and figures, if used
- [ ] Prepare the USB stick (see below)
- [ ] **Freeze the PDF on Monday evening**, commit and tag it (e.g. `submission`)

### Tuesday: print and hand in

- [ ] Print and bind at the copy shop
- [ ] Sign the declaration
- [ ] Hand in (or Wednesday)

### Wednesday: buffer / deadline

## Formal points (from the author, 2026-12-18)

- [x] **Chicago Manual of Style for consistency.** Decide what this covers:
  - (a) **Citation style:** switch biblatex from `style=numeric` to biblatex-chicago (`\usepackage[authordate,backend=biber]{biblatex-chicago}` or the notes style). Numeric citations [12] become author-date (Gloaguen et al. 2026). Check `\cite` and `\textcite` throughout and the look of the bibliography. Do this early (Friday or Saturday), since it changes the layout of every page with citations.
  - (b) **Editorial style:** serial comma (already used), headline-style capitalization of headings (already used), numbers, hyphenation, quotation marks. Check it during Sunday's read.
- [x] **"et al." in the bibliography for more than 3–4 authors.**
  - Current setting in main.tex: `maxbibnames=99` (all authors).
  - Change it to e.g. `maxbibnames=4, minbibnames=1` (4 or fewer authors: all names; more: first author + et al.), or `maxbibnames=3`.
  - If biblatex-chicago is used, set the same options there. Chicago itself would list up to 10 authors, so this is a deliberate deviation for brevity.
- [x] **Keep the "Use of AI" table (tab:ai-usage in main.tex) as short as possible.** There is no rule for it in the Prüfungsordnung yet. Suggested content:
  - one row per tool actually used: Claude Code for writing and research support, and the two reviewers of the blind review (Claude Code with Opus 5.5, Codex with GPT-6.2-Sol);
  - a single short purpose per row;
  - drop the placeholder rows (ChatGPT, DeepL, "further tools") unless they were used.

## Digital copy (USB stick)

Check first whether the examination office prescribes contents or formats (e.g. PDF/A, folder structure, a README).
Suggested contents, each folder with a short README.txt:

1. **Thesis**
   - `thesis.pdf`, identical to the printed version (PDF/A if required)
   - the LaTeX sources: \*.tex, references.bib, resources/, build.sh, no build artifacts
2. **Case study data**
   - case-studies.ods plus a PDF or CSV export of every sheet (readable without LibreOffice)
   - transcripts/ for the six runs (run-1 … run-4, run-7, run-8), the pilot sessions (trial-run-with-OpenCode.md, qwen-useCtoContext.md) and the dry run
3. **Agent setup and code of the runs**
   - the branches `ma-setup` and `ma-base`, and the result branch of every run (`ab/run-N` from ~/ab-runs/run-N, final commits as in review/key.tsv), as **git bundles** (`git bundle create`) or as patches against the start commit. Then the code is complete even if the CTO repository changes.
   - Only runs 1–4, 7 and 8: leave out ~/ab-runs/run-5 and run-6.
4. **Review**
   - review/: prompt.md, conventions.md, checklists/, export-runs.sh, run-reviews.sh, key.tsv, results/, results-codex/, unblinded.md, unblinded-codex.md
5. **Local model configuration**
   - the llama-server command, opencode.jsonc and the model file name with its source (lmstudio-community, Q4_K_M). Not the 21 GB model itself; a reference and, if wanted, its SHA-256 hash are enough.
6. **Optional: cited web sources** saved as PDFs, if the examination office or the supervisor expects it.

Leave out, or check before copying:

- Credentials and personal configuration: ~/.claude-ma/.credentials.json, API keys, ~/.claude memory, shell history.
- `notes/userReports.md`: reports of other CTO developers. Leave it out or anonymize it, since they did not agree to publication.
- node_modules, build artifacts, the scratch files of the review export.
- Skim the transcripts once for personal data (paths with the user name are harmless; tokens or e-mail addresses are not).
