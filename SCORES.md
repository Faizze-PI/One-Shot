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
| 4 | pending re-score | `0bd81d7` (P0 + teamwork + P1 + P2 rounds landed) | Re-score requested from the session above; no score recorded yet. | — |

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
