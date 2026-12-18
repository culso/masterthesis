# Chapters 6 and 7: cutdowns, figures, todos (written 2026-12-17, updated 2026-12-18)

Chapter 6 currently has ~6,800 words (detex, tables included), the largest chapter.
Words per subsection:

| Subsection                            | Words  |
| ------------------------------------- | ------ |
| 6.1 Overview of the Results           | ~570   |
| 6.2 Effect of the Agent Setup         | ~1,050 |
| 6.3 Comparison of the Agents          | ~1,000 |
| 6.4 Patterns Across the Runs          | ~1,270 |
| 6.5 The Reviewer's Perspective        | ~1,400 |
| 6.6 Answers to the Research Questions | ~660   |
| 6.7 Threats to Validity               | ~790   |

A realistic target is ~5,000 words. The cuts below add up to about 1,500–1,900 words.
Most of the length comes from repetition across subsections, not from content that can go entirely.

## 1. Potential cutdowns

### Structural option (largest saving, ~400–500 words)

The agent and configuration differences are described twice: once in 6.2/6.3, and once more in 6.4 ("What separates the agents", "What separates the configurations").

- **Option A (recommended):** cut 6.4 down to "What all runs share" and "Missing reuse is invisible to the developer".
  Move the one or two facts that 6.2/6.3 don't have yet into them:
  - OpenCode: silent truncation, invalid moves, duplicated grid logic → 6.3 "Quality of the results".
  - 13 vs. 1 convention prompts, "du" and icons only in the baseline → 6.2 "Codex" / "OpenCode".
    Then drop the two "What separates ..." paragraphs. Possibly rename 6.4 to "Common Patterns".
- **Option B:** merge 6.2 and 6.3 into one subsection, "Comparison by Agent and Configuration". Harder, since RQ1 vs. RQ2/3 map nicely onto 6.2 vs. 6.3.

### 6.1 Overview of the Results (~150 words)

- The "four patterns" preview the findings of 6.4 and 6.5.
- Keep patterns 1 and 2. Cut patterns 3 (the cryptography was never the problem; the category counts) and 4 (reviewer agreement) to one sentence each with a \cref, or drop them.
  6.4 and 6.5 say the same thing in more detail.
- The sentence on prompts without confirmations (7/17, 19/35) is already visible in the "Conf." column of the table → can go.

### 6.2 Effect of the Agent Setup (~250–300 words)

- **First paragraph:** the prose repeats Table "Use of the setup" line by line → keep 2–3 sentences:
  - all own skills used;
  - the Chakra MCP never used;
  - R5 met.
- **"Claude Code" and "Codex":** the raw numbers (prompts, durations, tokens) are in Table 8 and in the comparison paragraphs of 5.3/5.4. Keep only the percentages and the interpretation:
  - ceiling effect;
  - Gloaguen/Lulla;
  - saved correction rounds.
- **"OpenCode":** the explanation of the confounding with the run order (learning effects, dev server in advance) is repeated in 6.7 Internal validity → one sentence plus \cref{sec:eval-validity}.
- **"Project-specific versus generic knowledge":** overlaps with "Requirements of the setup" in 6.4 (R6, MCP server as a candidate for removal). Keep it in one place only, preferably here.

### 6.3 Comparison of the Agents (~250–300 words)

- **"Autonomy":** repeats the prompt counts of 6.1 and chapter 5. The run 2 "one-shot" passage appears both here and in 6.5.
  Keep it in 6.3 (RQ2 angle), and in 6.5 keep only the list of points the review found.
- **"Changes outside the task":** pure facts from chapter 5 (header, shared hook, ctoapps.json, the 1 px overflow) → two sentences, or merge into "Quality of the results".
- **"Quality of the results":** the list of all twelve averages repeats Tables 8/10 → keep only the ranking and the interpretation via the score anchors.
- **"Time and the local model":** tokens/s, time to first token and hour-long turns are already in sec:exp-agents and in 5.5 "Working with the local model" → keep only the evaluation (cost of each feedback round; privacy and no per-token cost).

### 6.4 Patterns Across the Runs (~150–250 words, more with Option A)

- **"Requirements of the setup"** (R1–R7, one sentence each) partly repeats 6.2.
  - Either replace it with a small table (requirement | evidence | met?),
  - or move it to the conclusion together with the Transferable Guidelines (04development.tex, sec:dev-guidelines, commented out). That would also fill the "contributions" part of chapter 7.
- **"What all runs share":** the four bullets can lose their last sentences (e.g., the details on runs 3/4 in the grapheme bullet).

### 6.5 The Reviewer's Perspective (~250–300 words)

- **"Where the AI reviewers erred":** the test-vector case is long (~120 words).
  Shorten it to two sentences in the text and put the details (spaces only for the line break, comments removed, scores unchanged) in a footnote, or move it entirely to 6.7 Construct validity, which mentions it anyway.
- **The icon case:** keep it (RQ4 material, as you wanted), but the effect on the agreement ("rises by one item in runs 1–3") could move to the table caption, which already has the dagger.
- **Run 2:** shorten the list of five review points to two or three examples.
- **"Agreement and consistency":** the numbers (1/3 of 42, 7/5 of 24) could go into a footnote.
- **"Consequences for the review process"** partly repeats the RQ4 answer in 6.6 → keep one of the two.

### 6.6 Answers to the Research Questions (~200–250 words)

- Each answer repeats its subsection. Shorten each RQ to 3–4 sentences with \cref; the chapter 7 summary will repeat them once more anyway (07conclusion.tex outline: 1–2 sentences per RQ there).
- RQ2 and RQ3 list the same limits as 6.3/6.4 → keep only the core sentence plus the reference.

### 6.7 Threats to Validity (~150–200 words)

- **Construct validity:** "scores rate the accepted state" and "review instrument flaws" are also argued in 6.5 → one sentence each plus a \cref.
- **Internal validity:** run order / Next.js / sessions of run 4 are already in 5.2.4 and 5.5 → keep them as a list without explanations.
- **Reliability:** the self-preference argument can be one sentence.

### Cut nothing here

- The three tables. They replace prose, and further cuts should lean on them more.
- The icon case and "systematic vs. random errors" (RQ4 core).
- "Missing reuse is invisible to the developer" (the strongest RQ4 argument).

## 2. Figure suggestions

In order of usefulness (also left as `% FIGURE` comments in 06evaluation.tex):

1. **Screenshots of the six final apps side by side** (2 x 3 grid, same input, light mode). Shows how differently the six apps implement the same idea and what "looks good" meant for acceptance. Source: run branches in ~/ab-runs/run-N; transcripts/run-2/run-2-visu.png exists. Fits 6.4 (or 5.x, see the optional TODO in 05implementation.tex).
2. **Tokens/s and time to first token over the prompts of runs 4 and 8** (line plot, compactions marked). Shows the slowdown with a fuller context and the waits of several minutes after compaction (RQ3). Data: last column of the OpenCode run sheets ("27.9 tok/s · 1.4s ttft"). Fits 6.3 "Time and the local model".
3. **Interventions per run as stacked horizontal bars** (Report / Hint / Instruction, confirmations hatched, grouped by agent). Shows the step from Claude Code (2 follow-up prompts) to OpenCode (36). Fits 6.1. Alternative: problem categories per run as a small heat map (runs x categories, counts in the NOTE of 6.1).
4. **Dot plot of the scores** (4 criteria x 6 runs, reviewer Claude vs. Codex side by side). Shows that the reviewers agree on OpenCode and that Codex is about one point stricter on the cloud runs. Fits 6.5. Could replace the score half of Table 10.
5. **Prompts vs. average score per run** (scatter, 6 points). Shows that more prompting did not lead to a better result (run 8: most prompts, lowest score). Fits 6.7 Construct validity or 6.1. Probably the weakest, since there are only 6 points.

## 3. Todos

### Answers only you can give (thesis text)

Chapter 6:

- [ ] 6.5: which of the six results would you merge after one review round, which need substantial rework, which would you rewrite? (CTO developer judgment)
- [ ] 6.5: from your proofreading, roughly how many AI comments were correct/relevant vs. wrong/irrelevant? One example of each besides the icon.
- [ ] 6.6 (optional): one or two sentences from your practice (first person allowed, marked as not measured): how long would an app like this take you without an agent?
- [ ] 6.1 / 5.5: classification of run 4, prompt 2 (answers to the questions counted as an Instruction). Keep it and state the exception, or change it → adjust Table 8 ("Conf." and R/H/I of run 4).
- [ ] 6.7: contamination check (see chapter 5).
- [ ] 6.7 / 5.2.5: blinding check (review/guess-prompt.md): run it, or drop the sentence in sec:exp-data and the todo in 6.7.

Chapter 5:

- [ ] Cite the Crypto Box source website (ciphermachinesandcryptology.com) as a bib entry.
- [ ] Contamination check: are Crypto Box implementations public (GitHub, other CrypTool versions)?
- [x] Codex: subscription or API key?
- [x] Did OpenCode start in its plan agent?
- [x] Qwen3.6-35B-A3B model card: verify the parameters and license, and cite it. Also check whether it recommends `preserve_thinking` for agentic use.
- [ ] Verify the architecture of the layers without full attention (KV cache paragraph).
- [ ] Appendix: llama-server command and opencode.jsonc.
- [ ] Source of the token numbers per agent (Claude Code: difference of usage counters; Codex: rounded status line; OpenCode: sum of sessions). Are cached tokens counted the same way?
- [ ] Questions to the agents missing from the logs (run 7: "Explain to me the 'Use result as input' button", run 8: "Do you have capabilities to see the website"): count them as prompts or not?
- [x] Number of compactions in run 4.
- [x] tab:agent-versions: context window of Claude Code (1M vs. 400k), GPT-6.2-Sol (tbd), Qwen version (tbd).
- [ ] Optional: what /skills and /mcp listed at the start of runs 1 and 2.
- [ ] Optional: source of the sampling parameters (OpenCode or GGUF defaults).
- [ ] Re-read the sentence "To make room for it, ..." in sec:exp-agents ("it" may wrongly refer to the encoder).
- [ ] Icon figure (resources/icons.pdf): one figure with six subfigures (`\usepackage{subcaption}`), 2 x 3 grid, rows = baseline/setup, columns = agents, subcaptions like "Claude Code, baseline", shared caption stating the layout. Not the combined image (no labels, Inkscape font) and not six separate figures (six figure numbers). Needs six separate icon files: preferably the original SVG from each run branch converted to PDF (`rsvg-convert -f pdf`), otherwise cut icons.pdf into six. Check which icon belongs to which run.

Chapter 4 (open \todo items that the runs can now answer):

- [ ] l. 196 / 206: your words on the vendor skills and on generic vs. project-specific knowledge. The runs answer it: the Chakra MCP was never called, chakra-ui-builder was read by Codex and OpenCode only, the own skills were used by all (see 6.2).
- [ ] l. 212: token overhead of the two MCP servers per agent (from the transcripts).
- [ ] l. 243: confirm auto-memory off and no connectors at the start of run 1.
- [ ] l. 268: update the list "once the runs show what works" → Codex loaded the skills (via shell), and the browser check ran in all setup runs.
- [ ] l. 287: Transferable Guidelines: mark the ones the results support, possibly move them to chapter 7 (see the comment in sec:eval-themes).

### Spreadsheet (case-studies.ods)

- [x] Run 8 sheet: "Branch (blind review)" says ab/run-7 → ab/run-8. "Local model details" shows run 4's start command → final command (with --mmproj, --n-cpu-moe 30, without preserve_thinking).
- [x] Legend: remove the abort placeholder "Budget reached (e.g. 90 min or 25 prompts)". Also update "Done: All items of the done checklist Y", which contradicts the acceptance criterion (app works and looks good from a newcomer's view).
- [x] Test-vector phrases in the Correctness comments of runs 1–3: already removed (checked 2026-12-17).

### Decisions

- [ ] appendix.tex: keep the invisible break points in the test vector (current state, committed in 47ccc5c) or go back to the spaces? export-runs.sh strips the break markers either way.
- [x] Which cutdowns from section 1 to apply (Option A for 6.4?).
- [ ] Which figures to make (section 2).

Chapter 7 (prose written 2026-12-18, ~1,800 words):

- [ ] Check the eight transferable guidelines (6 from 04development.tex, checked against the runs, plus 2 new ones: browser/self-check and planning for the review). Then delete the commented-out block in 04development.tex (sec:dev-guidelines).
- [ ] Recommendations: do you plan to merge the setup into the CTO main branch, and are the docs/ corrections already merged?
- [ ] Read the closing remark: it is the most opinionated paragraph of the thesis.

### Later

- [x] Chapter 7 prose (written 2026-12-18).
- [ ] Abstract and Kurzzusammenfassung: drafts written 2026-12-18 in main.tex (one page each, no \ac commands). Revise both together once chapter 6 is final.
- [ ] tab:ai-usage in main.tex: add both reviewers (Claude Code/Opus 5.5 and Codex/GPT-6.2-Sol for the blind review) and fill in the remaining \todo cells.
- [x] Commit chapter 6 (uncommitted since 47ccc5c).
