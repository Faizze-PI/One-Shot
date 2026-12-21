# One-Shot

**Industrial prompt system: turn any rough prompt into a failproof one-shot builder — then build complete, verified apps from a single line.**

Paste-ready prompts for agentic coding runtimes (OpenCode, Antigravity, and similar), with a documented method, canonical taxonomy, and a test suite.

## Files

| File | Role |
|------|------|
| [`PIPELINE_SETUP.md`](PIPELINE_SETUP.md) | **Entry point.** Industrial foundry: audit → forge → red-team (6 hostile inputs) → expert review → ship. Emits a source-specific industrial one-shot .md behind 8 hard acceptance metrics. |
| [`PROMPT_UPGRADER.md`](PROMPT_UPGRADER.md) | Light tier — same L0→L5 ladder without red-team/metrics (speed over rigor). |
| [`MASTER_ONESHOT_PROMPT.md`](MASTER_ONESHOT_PROMPT.md) | The builder, v2.0 agent edition — one idea in → plan, DESIGN.md, full files, executed verification, evidence-based FINAL REPORT out. |
| [`DEFECT_TAXONOMY.md`](DEFECT_TAXONOMY.md) | Canonical 8-class defect list + level mapping. Single source of truth — edit here first. |
| [`ONESHOT_PROMPT_SYSTEM.md`](ONESHOT_PROMPT_SYSTEM.md) | Method doc: L0→L5 ladder rationale, defect tables, 21-case test suite (16 master: 9 input + 7 agent, + 5 entry-point), `RESULTS.md` run-log convention. |

## Quick start

**Build an app from one line:**

1. Copy everything *inside* the outer four-backtick fences of `MASTER_ONESHOT_PROMPT.md` (fence lines excluded) into `ONESHOT.md` in your project.
2. Append one line to `AGENTS.md`: `When given a one-line app/website idea, follow ONESHOT.md end to end.` (Never overwrite an existing `AGENTS.md`.)
3. Send your one-line idea. The agent runs capability detection → plan → build → executed verification → evidence report, with zero clarifying questions.

**Forge a better prompt from a rough one:**

1. Start a new chat; paste the block from `PIPELINE_SETUP.md` (industrial) or `PROMPT_UPGRADER.md` (light).
2. Send your source prompt.
3. Receive a self-contained, project-specific one-shot `.md` plus an analysis/ship report.

## Design principles

- **Zero questions, one run** — assumptions are stated, never asked (plan-mode pause is the only legal stop).
- **Evidence over claims** — `PASS | FAIL | NOT RUN` rows with real exit codes; ≤3 fix attempts per check, then documented FAIL.
- **Capability before mode** — probe tools first; degradation ladder runs down to pure chat.
- **Adopt, never clobber** — existing `AGENTS.md` / `DESIGN.md` / `package.json` are obeyed and merged.
- **Red-team ship gates** — industrial tier survives 6/6 hostile inputs or ships nothing.
- **Self-containment** — every emitted prompt works in a fresh chat with zero references back.

## Verification status

- Two independent review passes (line-level fix verification + external benchmark against current official agent-prompt guidance) — all high-value findings applied; 3 alignment gaps (XML tagging, NEVER-density tuning, anti-slop negative lists) deliberately deferred and priced into the audit score.
- Fence integrity: all paste blocks verified programmatically (outer fence strictly longer than any inner fence).
- Live-run baseline: **complete** — first run recorded in `RESULTS.md`
  (SynapseCanvas, 2026-12-21): 5/5 metrics vs target, A4 + E4 + E5 cases
  PASS, 2/2 adversarial cases PASS, 7 logged build attempts, browser
  verification at 1440×900 + 390×844 with zero console errors. Screenshots
  and round-trip fixtures in `evidence/`. Further `vX.Y` claims require a new
  `RESULTS.md` entry with a delta line.

## License

Use and modify freely.
