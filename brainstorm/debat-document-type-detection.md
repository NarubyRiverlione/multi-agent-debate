# Plan: Document type detection for /debat

## Context

The `/debat` skill currently handles two scenarios via the existing CHANGE/GREENFIELD detection in the agent files. A second axis is needed: distinguishing between a **brainstorm** (idea validation) and a **product brief** (commitment validation).

The EvoSim2 debate exposed the mismatch — the Pragmatist assessed document completeness ("this describes a finished game, not a launchable one") instead of idea feasibility. The debate's purpose is to answer "is this worth pursuing?" — the next step after a positive outcome is planning (OpenSpec / Prince2), not building.

---

## Two detection axes

| Axis | Values | Already implemented |
|---|---|---|
| Change axis | CHANGE / GREENFIELD | Yes — dual identity in agent files |
| Document axis | BRAINSTORM / PRODUCT BRIEF | **No — this plan** |

### Detection signals

**BRAINSTORM:** open questions section, exploratory language ("we're not sure", "exploring", "idea"), rough structure, missing stakeholders / timeline / success criteria.

**PRODUCT BRIEF:** defined scope, named stakeholders, success criteria, timeline or milestones, formal sections ("requirements", "deliverables", "constraints").

---

## Business question matrix

| | BRAINSTORM | PRODUCT BRIEF |
|---|---|---|
| **GREENFIELD** | "Should we invest in pursuing the idea of X?" | "Should we commit to building X?" |
| **CHANGE** | "Should we invest in exploring replacing X with Y?" | "Should we commit to replacing X with Y?" |

---

## Changes

### `.claude/commands/debat.md`

**Step 1 — extend detection to two axes**

After reading the input file, detect both axes and state them visibly before proceeding:

> Mode detected: **GREENFIELD · BRAINSTORM** — evaluating whether this idea is worth pursuing.

**Step 3 — prepend document type context block to every agent prompt**

```
DOCUMENT TYPE: BRAINSTORM
Purpose: validate whether this idea is worth pursuing further.
Evaluate the merit and feasibility of the concept.
Do not assess document completeness or implementation readiness.
The next step after this debate is planning (OpenSpec / Prince2), not building.
```

or:

```
DOCUMENT TYPE: PRODUCT BRIEF
Purpose: validate whether this proposal is ready for commitment.
Evaluate scope clarity, stakeholder alignment, and execution readiness.
```

**Step 6 — add to Debate Metadata table**

| **Type** | Brainstorm / Product brief |

---

### `.claude/agents/pragmatist.md`

Add dual document-type framing under `## Your lens` (parallel to the existing change/greenfield dual identity):

- **If brainstorm:** Is this idea feasible to pursue given real constraints? What would a sensible next step look like?
- **If product brief:** Is this scoped, resourced, and ready to execute? What is missing before commitment?

---

## Files to modify

| File | Change |
|---|---|
| `.claude/commands/debat.md` | Step 1 detection, Step 3 context block, Step 6 metadata |
| `.claude/agents/pragmatist.md` | Dual document-type framing in lens section |

## Files NOT changed

| File | Reason |
|---|---|
| Other agent files | Adapt naturally from the business question framing |
| `brainstorm/template.md` | Open questions section already signals brainstorm |

---

## Verification

1. `/debat debates/async-standup.md` → **CHANGE · BRAINSTORM** — Pragmatist asks "is this worth exploring?" not "is this ready to ship?"
2. `/debat debates/EvoSim_DESIGN_V4.md` → **GREENFIELD · BRAINSTORM** — Pragmatist asks "is this idea feasible to pursue?" not "is this document production-ready?"
3. Create `debates/evosim-brief.md` with defined scope, stakeholders, and success criteria → **GREENFIELD · PRODUCT BRIEF** — Pragmatist asks "is this scoped and ready to commit?"
