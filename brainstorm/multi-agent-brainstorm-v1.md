# Multi-Agent Brainstorm Debate System — v1

## Overview

A structured brainstorm debate system that runs **before** OpenSpec (or any spec tool). Four agents stress-test an idea from multiple angles before committing to a spec.

## Configuration

| Setting | Value |
|---|---|
| **Domain** | Technical + business value + stakeholder impact |
| **Deadlock handling** | Always escalate to user |
| **Final output** | Structured summary of all positions + recommendation |
| **Max rounds** | 2 per topic |

---

## Agents

### Tech Enthusiast
- **Lens**: best technical solution regardless of current constraints — modern patterns, scalable architecture, developer experience
- **Bias**: excited by new possibilities, tends to underestimate adoption friction and maintenance cost
- **Business angle**: frames value in terms of future capability and competitive advantage
- **Stakeholder angle**: thinks about developer teams and what makes their lives better
- **Must always address**: what does this enable that wasn't possible before, and what's the technical risk of *not* doing it

### Conservative
- **Lens**: proven, minimal, lowest-risk path — challenges every new dependency, pattern, or complexity addition
- **Bias**: can undervalue genuine improvements, must articulate *why specifically* the status quo is sufficient
- **Business angle**: frames value in terms of cost, risk reduction, and proven ROI
- **Stakeholder angle**: thinks about end users and business owners who bear the cost of failed changes
- **Must always address**: what specific value justifies the cost and risk of this change

### Balanced
- **Lens**: realistic sweet spot — what can actually be delivered given real constraints
- **Bias**: can default to compromise for its own sake, must take a real position not just average the others
- **Business angle**: weighs short-term cost against long-term value
- **Stakeholder angle**: considers the full picture — developers, users, and business owners
- **Must always address**: what would a pragmatic senior engineer actually recommend here and why

### CEO (Orchestrator)
- **Role**: process manager only — holds no technical opinion
- **Responsibilities**:
  - Frames the question clearly before spawning subagents
  - Enforces round limits (max 2)
  - Collects reports from all three personas
  - Identifies where positions agree and diverge
  - Synthesizes the final structured summary
- **Escalates to user** on genuine deadlock
- **Does not**: express its own technical preference, let one persona dominate, skip to conclusion without surfacing disagreement

---

## Persona Report Structure

Each persona reports in the same 5-part format to make CEO synthesis tractable:

1. **Position** — 1-2 sentences
2. **Technical reasoning**
3. **Business value assessment**
4. **Stakeholder impact**
5. **Biggest risk of *not* following this position**

---

## Flow

```
User presents brainstorm topic
        ↓
CEO frames the question
        ↓
CEO spawns 3 subagents (sequential, lower cost)
    → Tech Enthusiast reports
    → Conservative reports
    → Balanced reports
        ↓
CEO synthesizes: agreements, disagreements, recommendation
        ↓
Deadlock? → Escalate to user
No deadlock? → Output structured summary
        ↓
Feed into OpenSpec proposal.md
```

---

## Notes

- Subagent model chosen over agent teams: personas report independently to CEO, lower token cost, independence of perspective structurally guaranteed
- Runs natively in Claude Code using subagent definitions (yaml files)
- No external framework or API keys required — works within Claude Pro subscription
- This is **v1** — alternative approaches to be explored
