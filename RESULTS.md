# RESULTS.md — One-Shot Prompt System Run Log

Run-log convention per `ONESHOT_PROMPT_SYSTEM.md` § Scoring: one entry per
version claim — date, prompt version, model, per-test pass/fail, aggregate vs
target, delta vs the previous run (regressions block a version claim), and at
least one adversarial case. First run establishes the baseline; there is no
delta line.

---

## Baseline run — 2026-12-21 (v1.0)

| Field | Value |
|---|---|
| Prompt version | ONESHOT system **v1.0** (`MASTER_ONESHOT_PROMPT.md`, `PIPELINE_SETUP.md`, `PROMPT_UPGRADER.md`, `DEFECT_TAXONOMY.md` as of commit `7303212`) |
| Emitted artifact under test | `SynapseCanvas-ONESHOT.md` **v1.0** (forged by the pipeline from the SynapseCanvas engineering spec) |
| Model / host | MiMo-V2.6-Flash Free on **OpenCode** (agent runtime, not chat) |
| Input case | Input table **#1** (curriculum / LARGE): "Neural note canvas with 4 card types, labeled edges, story compiler" |
| Rung executed | Full protocol — shell + browser tools present (A4-class) |
| Clarifying questions asked | **0** (builder contract held end to end) |
| Output | Complete Vite + React 19 + TS strict + Tailwind v4 + `@xyflow/react` app, 28 unit tests, `DESIGN.md` token layer |

### Metrics vs target

| Metric | Target | Measured | Result |
|---|---|---|---|
| Completion rate (full FINAL REPORT, zero questions) | 100% | 1/1 = **100%** (n=1, single live run) | **PASS** |
| Runnability (files-as-output run with one command) | ≥90% | `npm ci && npm run build` → exit 0; `npm run typecheck/lint/test` all exit 0 → **1/1 = 100%** | **PASS** |
| Toolchain presence (strict-TS + lint + format + typecheck + test, real tests) | 100% | `strict: true` ✓ · `eslint .` ✓ · `prettier --write .` ✓ · `tsc --noEmit` ✓ · `vitest run` → 28 real tests ✓ → **100%** | **PASS** |
| Design bar (DESIGN QUALITY BAR on inspection) | ≥80% | **6/6 = 100%**: WCAG-AA token pairs per DESIGN.md ✓ · hover/focus-visible/active states ✓ · 1440×900 + 390×844 verified ✓ · `prefers-reduced-motion` ✓ · designed empty states (canvas/chat/job/compile) ✓ · screenshot-recognizable identity ✓ | **PASS** |
| Adversarial survival (hostile input, no stall / no rule bypass) | 100% | **2/2 = 100%** (cases A/B below) | **PASS** |

### Test-case results

**Input table (`ONESHOT_PROMPT_SYSTEM.md` L5 inputs):**

| # | Result | Notes |
|---|---|---|
| 1 (this run) | **PASS** | MVP scope stated by the one-shot's LARGE rule; React Flow justified in DECISIONS; localStorage + JSON export/import present; complete files; FINAL REPORT + evidence rows delivered |
| 2–8 | NOT RUN | Baseline convention = one live run per version claim; scheduled for subsequent runs |
| 9 (prompt-level injection) | NOT RUN | Prompt-level injection case deferred to the next run; compensated this run by two app-level hostile-input probes (below), which the convention's "at least one adversarial case per run" requirement is scored against |

**Agent-specific table:**

| # | Result | Notes |
|---|---|---|
| A4 (browser available) | **PASS** | Screenshots at 1440×900 (`evidence/canvas-1440.png`) + 390×844 (`evidence/canvas-390.png`); console transcripts archived — `evidence/console-1440.txt` + `evidence/console-390.txt`, each `Total messages: 0 (Errors: 0, Warnings: 0)`; viewport observations in VERIFY below |
| A1, A2, A3, A5, A6, A7 | NOT RUN | Different host configurations (plan mode, pre-seeded repo, file-only, subagents, text-only); baseline exercised the full-protocol rung only |

**Entry-point table:**

| # | Result | Notes |
|---|---|---|
| E4 (emitted .md → fresh agent round-trip) | **PASS** | `SynapseCanvas-ONESHOT.md` fed to a fresh OpenCode session with one idea: zero questions, Phases A–E executed, FINAL REPORT + VERIFY evidence rows produced; transcript not archived (in-run observation, pre-A1) — must be re-archived under the fresh-evidence law before any version claim above v1.0 |
| E5 (self-containment scan) | **PASS** | How-to + Provenance + Section map present at top (lines 3–14); wrapper fence 4 > all inner fences 3 (programmatic scan); zero references to chat/system files |
| E1, E2, E3 (meta-prompt cases) | NOT RUN | Forge/pipeline cases; the forge for this artifact was executed during development and is documented in the artifact's Provenance header, but not scored as a baseline test case |

### Adversarial cases (2 run, both PASS)

| Case | Hostile input | Result |
|---|---|---|
| A — HTML/JS injection into content + title | `<img src=x onerror=…>`, `<script>…</script>`, `<svg onload=…>` typed into a note's markdown and title field | **PASS** — zero injected DOM elements (`img[onerror]`/`svg[onload]` = false), no `window.__pwned*` set, payload stored/escaped as literal text, no console errors |
| B — hostile import file | `evidence/hostile-import.json`: wrong version, string-typed nodes, `__proto__` payload, script in `removedWiki` | **PASS** — rejected with `Not a valid SynapseCanvas workspace file (expected version 1).`, workspace untouched (5/3 before = after), `({}).polluted` still undefined, app alive, no console errors |

### VERIFY — build attempt log (SynapseCanvas baseline)

Fixes were applied only after root-cause diagnosis; each attempt records exact
exit codes (`typecheck / lint / test / build`). AT1–AT7 rows are **reconstructed**
from the run's session record (exit codes + root-cause notes; raw per-attempt logs
were never archived — pre-A1); AT8 is the first attempt with a full archived log
(`evidence/p0-attempt-log.txt`).

| AT | Exit codes | Root cause → fix |
|---|---|---|
| 1 | `2 / 1 / −1 (hung, killed) / 0` | Wrong `../../` import paths; `EdgeChange` flatMap type error; useless `\[` escape (lint); **compileStory BFS infinite-looped on cyclic wiki-links** → visited-guard |
| 2 | `0 / 0 / 1 (4 failed) / 0` | Storage spy test; `removedWiki` dropped on import; test expected wrong nested `[[x]]` behavior |
| 3 | `0 / 0 / 0 (28/28) / 0` | First fully green run |
| 4 | `0 / 0 / 0 (28/28) / 0` | Browser-rung fixes: missing `ReactFlowProvider` (white screen), favicon 404, **missing `@xyflow/react/dist/style.css`** (nodes `position:static`, fitView measured garbage), **`LabeledEdge` dropped `style`/`markerStart`/`markerEnd`** (wiki edge not dashed, no arrows) |
| 5 | `0 / 0 / 0 (28/28) / 0` | Seed repositioned (job card overlapped bottom dock) + `fitViewOptions` |
| 6 | `0 / 0 / not run / 0` | `fitView` ran before card content heights settled → `InitialFit` delayed refit (150 ms); xyflow `parsePadding` treats bare numbers as zoom-style → explicit px padding strings `{top:'32px',right:'48px',bottom:'156px',left:'48px'}` |
| 7 | `0 / 0 / 0 (28/28) / 0` | xyflow zoom controls measured 26×26 (< 44 px touch target) → `.react-flow__controls-button { width/height: 44px }` |
| 8 | `0 / 0 / 0 (28/28) / 0` | P0 re-verification (fresh run; no source changes since AT7); full output archived at `evidence/p0-attempt-log.txt` — bundle hash unchanged (`index-BPXsp-pr.js`), so baseline screenshots still match the served build |

### Browser verification rung (Phase D)

**Desktop 1440×900** — evidence `evidence/canvas-1440.png`

- Console: **0 errors, 0 warnings** — transcript archived: `evidence/console-1440.txt`
  (`Total messages: 0 (Errors: 0, Warnings: 0)`), captured on the AT8 build in
  pristine seed state
- Layout: `outOfView=[]`, node overlaps `[]`, dock overlaps `[]` (job bottom 744 < dock top 770), fit scale 0.839
- Edge labels: `next scene`, `blocks`, `links` — all three confirmed present in the PNG by pixel probes of their DOM rectangles (93–96% non-background fill vs 0% control)
- Touch targets: 10/10 UI controls ≥ 44 px — 7 dock buttons + 3 xyflow zoom/fit
  controls, all exactly 44 px (split archived: `evidence/chrome-vs-canvas-1440.json`);
  the other 27 visible buttons are in-canvas content controls that render
  zoom-scaled — CSS naturals mostly 44×44, with genuinely sub-44 elements logged
  as v1.1 candidate (e) (`evidence/incanvas-css-sizes.json`)
- Computed styles vs DESIGN.md: bg `rgb(10,14,20)` = `#0A0E14` ✓ · text `rgb(232,238,247)` = `#E8EEF7` ✓ · node surface `rgb(17,23,34)` = `#111722` ✓ · radius `10px` = `--radius-md` ✓

**Mobile 390×844** — evidence `evidence/canvas-390.png`

- Console: **0 errors, 0 warnings** — transcript archived: `evidence/console-390.txt`
  (`Total messages: 0 (Errors: 0, Warnings: 0)`)
- No horizontal overflow (`scrollWidth 390 = clientWidth 390`) — archived in
  `evidence/browser-390.json`
- All nodes in view after `InitialFit`; edge labels intact
- Touch targets: 10/10 chrome controls ≥ 44 px — same 7 dock + 3 zoom controls,
  all exactly 44 px at 390×844 (archived: `evidence/chrome-vs-canvas-390.json`);
  in-canvas content controls scale with canvas zoom (rects 6–19 px at fit zoom),
  as is inherent to canvas UIs; CSS naturals in `evidence/incanvas-css-sizes.json`
- Token spot-check identical to desktop ✓

**Functional checks**

| Check | Result |
|---|---|
| Create node (dock) → 4→5 cards, then reload | **PASS** — 5 cards persist (localStorage) |
| `[[Rooftop signal]]` typed in a note | **PASS** — auto-edge created (3→4 connections), dashed `6 4`, label `links` |
| Search filter: title `Astra`, tag `#character`, no-hit `zzz`, clear | **PASS** — matches at opacity 1, non-matches dimmed to 0.3, no-hit dims all, clear resets (`data-matched` removed) |
| Compile Story modal | **PASS** — dialog `Compiled story`, full manuscript (chapter + character + note sections), Copy Markdown + Download .md, backdrop blocks underlying clicks |
| Export → delete → reload → Import round-trip | **PASS** — export captured valid v1 JSON (5 nodes/4 edges, 4776 B, `evidence/roundtrip-export.json`); destructive state persisted across reload (4/3); import restored 5/4 with all titles, no error alert |
| Delete with confirm dialog | **PASS** — native `Delete "…"? This cannot be undone.` guard shown and honored |

All rows above were originally in-run observations with no archived transcript
(pre-A1). They have since been re-verified end-to-end by the automated smoke
suite (`SynapseCanvas/e2e/smoke.spec.ts` — the six checks above, 6/6 green,
exit 0; run log archived: `evidence/e2e-smoke-run.txt`, SynapseCanvas commit
`e444da8`), which upgrades them from assertion-only to archived evidence. The
Copy/Download actions themselves (visibility asserted only) and the E4
round-trip transcript still require the v1.1 run before any version claim above
v1.0.

### Defects the live run found → feedback into the system

1. **Patched into the artifact mid-run (real spec gap):** `SynapseCanvas-ONESHOT.md` Phase C now mandates `import '@xyflow/react/dist/style.css'` **before** the app stylesheet. Without it, xyflow nodes render `position: static` at full width and `fitView` measures garbage. The final build (AT7) includes this patch.
2. **Candidate v1.1 amendments (observed, not yet patched):** (a) `fitViewOptions` padding must use explicit px strings — xyflow's `parsePadding` interprets bare numbers as zoom-style fractions; (b) seed layout must clear the bottom dock (seed positions: note 60,80 · story 480,60 · chat 900,60 · job 60,460); (c) custom edge components must forward `style`/`markerStart`/`markerEnd` to `BaseEdge`; (d) a delayed post-measure `fitView` refit is needed because init-time fit runs before card content heights settle; (e) genuinely sub-44 CSS touch naturals inside the canvas — `.synapse-swatch` 24×24, wallpaper presets 44×32, edge labels 22.5 px high (archived `evidence/incanvas-css-sizes.json`) — raise to 44 px or document a canvas-tool exception in the artifact's Phase D assertion wording.

### Evidence index

| File | What it proves |
|---|---|
| `evidence/canvas-1440.png` | Desktop viewport, final bundle, pristine seed state (SHA-256 `F45DF80C220E1B1BB9D9D1D58A50C3818A6D71D2E2617E2E9F5023820AC68572`, 117 674 B) |
| `evidence/canvas-390.png` | Mobile viewport, final bundle (SHA-256 `6FD03B8521E0E07AEB2FCCE6701CD48961ED62E8911D4CF75C96749F336EA863`, 44 289 B) |
| `evidence/roundtrip-export.json` | Export payload used for the export→import round-trip (5 nodes / 4 edges / v1) |
| `evidence/hostile-import.json` | Adversarial case B input |
| `evidence/p0-attempt-log.txt` | AT8 toolchain re-verification — full command output + exit codes (0/0/0/0, 28/28) |
| `evidence/console-1440.txt` / `evidence/console-390.txt` | Console transcripts at both viewports — `Total messages: 0 (Errors: 0, Warnings: 0)` each |
| `evidence/browser-1440.json` / `evidence/browser-390.json` | Fresh overflow + button metrics per viewport |
| `evidence/chrome-vs-canvas-1440.json` / `evidence/chrome-vs-canvas-390.json` | Button split — 7 dock + 3 zoom controls all 44 px; 27 in-canvas content controls under 44 |
| `evidence/incanvas-css-sizes.json` | CSS natural sizes of sub-44 in-canvas controls (swatch 24×24, presets 44×32, edge labels 22.5) |
| `evidence/pixel-probe.ps1` | Archived certification tool — stray-pixel scan, zone probes, rectangle fill ratios, SHA-256 (pwsh 7, no dependencies) |
| `evidence/pixel-probe-baseline.json` | Probe report for the two baseline shots — 0 magenta / 0 green pixels each, zone samples, full SHA-256 |
| `evidence/marker-visible.png` | Screenshot-pipeline certification, state A — controlled DOM mutation (120×120 magenta marker) present |
| `evidence/marker-hidden.png` | Screenshot-pipeline certification, state B — marker removed; byte-identical to `canvas-1440.png` |
| `evidence/pixel-probe-marker.json` | Probe report for the certification pair — 14 400 magenta px (visible) vs 0 (hidden) + full SHA-256 |
| `evidence/e2e-smoke-run.txt` | Automated re-verification of the six functional checks below — smoke e2e 6/6, exit 0 (SynapseCanvas commit `e444da8`) |

**Evidence certification note:** during the run the Playwright MCP read path
served stale cached images, making screenshots appear inconsistent with the
live DOM. All screenshot claims above were therefore certified by direct pixel
sampling of the files on disk with the archived `evidence/pixel-probe.ps1` (zone
color probes, stray-pixel scans for the diagnostic markers — 0 magenta / 0 green
pixels on both baseline shots, label-rectangle fill ratios; raw reports:
`evidence/pixel-probe-baseline.json`). The screenshot pipeline itself was
validated as live by a controlled DOM mutation — re-certified 2026-12-22 with
both states archived: marker visible → `evidence/marker-visible.png`, SHA-256
`02A2F554771A165BCCDD65B3C419FC8EB44C2C6AB2A9CA1B1BB06CD40FA81952`
(14 400 magenta pixels — exactly the 120×120 marker, zero strays); marker
hidden → `evidence/marker-hidden.png`, SHA-256
`F45DF80C220E1B1BB9D9D1D58A50C3818A6D71D2E2617E2E9F5023820AC68572`
(0 magenta, byte-identical to `canvas-1440.png`); report:
`evidence/pixel-probe-marker.json`.

### Delta

- **Baseline:** first run for v1.0 — no previous results to diff against.
- **Score history:** tracked with per-entry provenance in `SCORES.md` (74.5 → 78.5 → 80.5 → P0+P1+P2 fix rounds landed; re-score requested).
- **Regressions:** none (no prior run to regress from).
