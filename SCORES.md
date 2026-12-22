# SCORES — Tracked Score History

Reviewer score for the One-Shot prompt system, one entry per review round.
Every entry pins the **reviewed state** (commit SHA — reproducible via
`git show <sha>`) and names its **backing artifact**. Standing vocabulary follows
`MASTER_ONESHOT_PROMPT.md` §Phase D / `ONESHOT_PROMPT_SYSTEM.md`: *established*
(evidence archived in-repo), *external-citable* (backing lives in a recorded
external session), *assertion-only* (no backing artifact — must not be quoted as
established).

| # | Score | Reviewed state | Backing artifact | Standing |
|---|-------|----------------|------------------|----------|
| 1 | 74.5 | `6738b5d` (initial release) | Review session not recorded. Circumstantial in-repo backing: `6954544` is titled "post-score review round" and lands fixes D1–D7 from that review. | assertion-only |
| 2 | 78.5 | `7303212` (D9–D12 + nit fixes) | Review session not recorded; the value is recorded in `RESULTS.md` §Delta. | assertion-only |
| 3 | 80.5 | state after `3e8bb7f` (RESULTS baseline), before the P0 round | Reviewer session `ses_d6648176effe5uKNj97M3VoxIE` — holds the full review, the 80.5 score, and the unified P0/P1/P2 remediation plan executed since. | external-citable |
| 4 | pending re-score | `0bd81d7` (P0 + teamwork + P1 + P2 rounds landed) | Re-score requested from the session above; no score recorded yet. Outcome landed as row 5. | — |
| 5 | 84 | `2533295` (P2 docs closure: red-green proof, git policy, handoff state, AI-speed RUN, provenance tracker) | Reviewer session `ses_d6648176effe5uKNj97M3VoxIE` — full re-score; P0/P1 closure statements; remaining gate for 85–86 priced as the v1.1 run + N13. | external-citable |
| 6 | 85 | `45ece01` (N13 archived e2e evidence `evidence/e2e-smoke-run.txt` + functional-section upgrade; SynapseCanvas repo `945692b`→`e444da8`) | Same session — re-score; MUST-FIX none; 2 SHOULD-FIX (v1.1 run unsettled; this log stale) both recorded, the second closed by rows 5–6. | external-citable |
| 7 | pending re-score | `5b9c673` (v1.1 run: RESULTS entry for input #9 + E1/E3/E4, all v11 evidence archived, baseline E4 preconditions closed; preceded by `b991ae2` SCORES rows 5–6) | Re-score requested from the session above for the 85–86 band; no score recorded yet. Outcome landed as row 8. | — |
| 8 | 86 | `73270b8` (row 7 opened; scored state = `5b9c673` v1.1 entry + `b991ae2` SCORES catch-up — HEAD differs only by the SCORES append itself) | Reviewer session `ses_d6648176effe5uKNj97M3VoxIE` — re-score; MUST-FIX none; both priced gates closed (v1.1 run archived, log caught up); 1 SHOULD-FIX (broken `audit-injection-network.txt` pointer) + 2 nice-to-haves (index rows, full SHA) cleared post-score in the evidence-hygiene commit. | external-citable |

## Rules

- Never update a score in place — append a new row; history is append-only.
- A score may only move to *established* when its backing artifact is archived
  in `evidence/` (A1 fresh-evidence law).
- The reviewed state must be a commit SHA that exists on `master`; if the work
  under review is not committed (e.g. an un-repo'd folder), the entry is
  *assertion-only* by definition.
- Score deltas in `RESULTS.md` §Delta are a pointer to this file, not a second
  source of truth.

## Log

- 2026-12-22 — rows 1–3 reconstructed from `RESULTS.md` §Delta and commit
  messages; row 4 opened (re-score requested for `0bd81d7`).
- 2026-12-22 — row 5 appended: re-score 84 at `2533295` (reviewer session
  `ses_d6648176effe5uKNj97M3VoxIE`); row 4's requested re-score resolved.
- 2026-12-22 — row 6 appended: re-score 85 at `45ece01` (same session);
  MUST-FIX none, 2 SHOULD-FIX (v1.1 run unsettled → results entry pending;
  this log stale → closed by rows 5–6).
- 2026-12-22 — row 7 opened (re-score requested for `5b9c673`, the settled
  v1.1 run entry).
- 2026-12-22 — row 8 appended: re-score **86** at `73270b8` (same session);
  MUST-FIX none; both 85–86 gates closed; row 7's requested re-score resolved.
  Post-score evidence hygiene (injection-audit pointer, v1.1 index rows, full
  SHA-256) cleared alongside this row.
