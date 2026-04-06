# Multi-Agent Brainstorm Debate System — v3 (Next Phase Concept)

## What changes from v2

v2 uses fixed personas with philosophical biases around change. v3 shifts to a corporate stakeholder model where personas represent real organizational departments with natural biases baked into their function. The CEO dynamically selects which departments are relevant per topic rather than always spawning the same three agents.

## Why this is a later milestone

- CEO requires judgment to select personas, not just orchestrate them — significantly more complex prompt engineering
- Personas must be flexible enough to apply their departmental lens to any topic without being over-specified
- Risk of personas becoming generic if role definition isn't tight enough
- Build and learn from v2 first

---

## Configuration

| Setting | Value |
|---|---|
| **Domain** | Organizational + business value + stakeholder impact |
| **Deadlock handling** | Always escalate to user |
| **Final output** | Structured summary of all positions + recommendation |
| **Max rounds** | 2 per topic |
| **Persona selection** | Dynamic — CEO chooses per topic |

---

## Department Pool

The CEO selects 3-4 departments per topic from this pool:

### HR
- **Lens**: people impact, adoption friction, training cost, resistance to change, who gets displaced or upskilled
- **Always addresses**: who is affected, can people adapt, what does this cost in human terms

### Finance
- **Lens**: budget, total cost of ownership, ROI timeline, risk exposure, "show me the numbers"
- **Always addresses**: what does this cost, when does it pay back, what's the financial risk

### Administration / Operations
- **Lens**: daily workflow reality, practical usability, non-technical user experience, "will this work for someone on the ground"
- **Always addresses**: how does this change daily work, is it actually usable, what breaks in practice

### Direct Manager / Team Lead
- **Lens**: execution reality, team capacity, delivery timeline, what this means for the people doing the work
- **Always addresses**: can we actually deliver this, do we have the capacity, what does this demand from the team

### Risk / Compliance
- **Lens**: what could go wrong legally, regulatorily, or reputationally, what exposure does this create
- **Always addresses**: what are the legal or compliance implications, what's the reputational risk, what happens if this fails publicly

---

## CEO Behavior in v3

Before spawning any subagents the CEO:

1. Reads the topic
2. Selects 3-4 relevant departments from the pool
3. Explicitly states which departments it selected and why
4. Explicitly states which departments it skipped and why
5. Frames a specific question for each selected department
6. Spawns subagents and collects reports
7. Synthesizes agreements, disagreements, recommendation

The selection reasoning itself is valuable output — it surfaces which organizational dimensions matter for this topic.

---

## Persona Report Structure

Same 5-part format as v2, reasoned through the departmental lens:

1. **Position** — 1-2 sentences
2. **Problem assessment** — is this a real pain worth solving from our department's view
3. **Business value** — cost of change vs cost of inaction for our department
4. **Stakeholder impact** — who in our department wins, loses, bears the risk
5. **Risk of not following this position**

---

## Flow

```
User presents brainstorm topic
        ↓
CEO reads topic and selects 3-4 relevant departments
CEO explains selection and skipped departments
        ↓
CEO frames department-specific question per persona
        ↓
CEO spawns selected subagents (sequential)
    → Department A reports
    → Department B reports
    → Department C reports
    → Department D reports (if selected)
        ↓
CEO synthesizes: agreements, disagreements, recommendation
        ↓
Deadlock? → Escalate to user
No deadlock? → Output structured summary
        ↓
Feed into OpenSpec proposal.md
```

---

## Open Questions for when this becomes active

- How many departments should the pool contain maximum before it becomes unwieldy
- Should the user be able to override the CEO's department selection before spawning
- Should departments be definable per project (company-specific org structure)
- How to keep department personas focused when topics are very broad

---

## Notes

- v3 is deliberately not being built yet — learn from v2 first
- The dynamic selection by CEO is the key innovation over v2
- Corporate stakeholder framing maps directly to real organizational dynamics a functional analyst navigates daily
