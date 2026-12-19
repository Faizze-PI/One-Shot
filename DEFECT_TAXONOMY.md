# DEFECT TAXONOMY — Canonical (v1.0)

> **This file is the single source of truth** for the defect classes and the
> L0→L5 level mapping. Every prompt in this system (`PROMPT_UPGRADER.md`,
> `PIPELINE_SETUP.md`, `ONESHOT_PROMPT_SYSTEM.md`) reads THIS list when the file
> is reachable; their embedded copies are fallback summaries only. If you edit a
> defect class, edit it here first — never only in a consumer.

## The 8 defect classes

| # | Class | Evidence symptoms in a source prompt | Repaired by |
|---|-------|--------------------------------------|-------------|
| 1 | Multi-turn dependency | "wait for my approval", plan gates not tied to harness plan modes, "then tell me" loops | L1 |
| 2 | Missing output contract | Format chosen ad hoc each run; no section order; no report schema | L1 |
| 3 | No quality bar | Generic/unstyled output possible; adjectives without units; no measurable pass criteria | L3 |
| 4 | No ambiguity handling | Vague input → stall or clarifying questions; no defaults registry | L4 |
| 5 | No scope guardrail | Big idea → truncated work; no MVP cut line; no "shrink scope, never quality" | L4 |
| 6 | No verification | Static claims, self-attested PASS, no executed checks, no evidence rows | L4 |
| 7 | Audience/context invisible | Constraints live in prose ("for teenagers, zero setup") instead of enforced rules | L4 |
| 8 | Chatbot-only execution | Files pasted instead of written, no capability/plan-mode detection, greenfield clobber risk, no terminal conditions (the v1→v2 defect family) | L5 |

## Level mapping (the L0→L5 ladder)

- **L0** — the source prompt itself (never a repair level; always the starting point)
- **L1 Contract** ← classes 1, 2 — role, zero-question stance, fixed report contract
- **L2 Pipeline** ← reasoning-depth gaps (no numbered class; added when the source
  jumps straight to output without staged reasoning)
- **L3 Quality bar** ← class 3 — measurable design/code assertions
- **L4 Fail-safes** ← classes 4, 5, 6, 7 — defaults registry, MVP cut line,
  terminal conditions + evidence requirements, prose→rules enforcement, handoff guarantee
- **L5 Agent layer** ← class 8, or ANY agent-runtime target (always applied for
  agents — execution mechanism, not polish): capability probe before mode decision,
  degradation ladder, workspace writes, executed fix-loop, adopt-never-clobber,
  evidence-based FINAL REPORT, context/resume state, subagent delegation for LARGE

## Rules of use

1. Score every source against all 8 classes; each hit needs an evidence quote + severity.
2. A class marked "present" MUST be repaired in the output — the consumers'
   self-check stages (upgrader Phase 7, pipeline S6) enforce this against THIS
   file's mapping.
3. Levels may be skipped only when the source already satisfies them; say so in
   the analysis report.
4. Classes 1–7 scope the L0-era chatbot defects; class 8 was added in v2.0 after
   the agent-rewrite review. Counts in consumer docs must always say **8**.
