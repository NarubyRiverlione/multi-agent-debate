# Multi-Agent Brainstorm Debate System — Overview

## Intent

Most ideas fail not because they were poorly executed but because they were never properly challenged before execution began. This system is a structured brainstorm debate layer that runs **before** any spec or planning tool is involved.

The goal is to stress-test an idea from multiple genuinely distinct perspectives before committing to a direction. Not to find consensus for its own sake, but to surface the real tensions, risks, and opportunities that a single-perspective brainstorm would miss.

The output feeds directly into a spec tool (e.g. OpenSpec) as a well-reasoned proposal — not a vague idea, not a one-sided pitch.

---

## How it works

A **Moderator** receives a brainstorm topic from the user. It frames the question in business terms, then spawns five subagents — each with a distinct lens and a natural bias. Each subagent reports back independently. The Moderator synthesizes the positions, surfaces agreements and disagreements, and produces a structured recommendation.

If genuine deadlock exists after two rounds, the Moderator escalates to the user rather than forcing a false consensus.

The debate is dynamic — personas can be won over by strong arguments from others. When the Status Quo Guardian is persuaded, that means something. When the Risk Analyst finds no mitigation strategy, that also means something.

---

## Design decisions

**Why subagents and not agent teams**
Personas report independently to the Moderator. They do not talk to each other directly. This preserves the independence of each perspective — the Change Advocate cannot convince the Guardian before the Moderator sees the raw positions. Lower token cost, cleaner architecture.

**Why 5 personas**
Each covers a genuinely distinct angle. Adding more would split existing perspectives rather than add new ones. The five core questions are: what do we gain, have we earned the right to change, does this help the person on the ground, can we realistically do this, and what could go wrong.

**Why business analysis framing, not technical**
This layer runs before OpenSpec. Technology is not the question yet. The question is whether this is the right thing to do, for whom, and at what cost. Technical decisions come later.

**Why the Moderator holds no opinion**
The value of the system is in the tension between perspectives. A Moderator with an opinion would collapse that tension. Its job is to manage the process and synthesize honestly — not to pick a winner before the debate starts.

---

## Milestones

> **Only Milestone 1 is currently in scope.** Milestones 2 and 3 are documented for future reference and will not be built until Milestone 1 is stable and validated.

| Milestone | Version | Status                      | Description                                                                                                                                                       |
| --------- | ------- | --------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 1         | v2      | **🟢 In scope — build now** | Debate system with Moderator + 5 personas. Business analysis framing. Output: structured summary + recommendation                                                 |
| 2         | v3      | 🔵 Future                   | Corporate stakeholder model — Moderator dynamically selects relevant departments per topic from a pool (HR, Finance, Operations, Team Lead, Risk/Compliance)      |
| 3         | v4      | 🔵 Future                   | PRINCE2 artifact agent — receives debate output from Moderator and generates the appropriate PRINCE2 artifact (Project Brief or Business Case depending on stage) |

---

### Milestone 1 — v1 reference

v1 is kept as a reference only. It used tech-focused personas (Tech Enthusiast, Conservative, Balanced) and is superseded by v2's business analysis framing.

---

## Moderator Guardrails

The Moderator is responsible for enforcing the following guardrails during the debate. Not all guardrails are equally enforceable in a pure prompt-based approach — this distinction is called out explicitly below.

### Enforceable via prompts

| Guardrail                       | Mechanism                                                                                                           |
| ------------------------------- | ------------------------------------------------------------------------------------------------------------------- |
| **Max rounds**                  | Moderator is instructed to force closure after 2 rounds regardless of convergence                                   |
| **Report structure compliance** | Moderator rejects any persona response that does not follow the 5-part format and requests a compliant resubmission |
| **Scope enforcement**           | Moderator flags and discards reasoning that falls outside a persona's defined lens                                  |
| **Output length**               | Each persona is instructed to respond in no more than 300 words — indirectly limits generation time and cost        |
| **Deadlock escalation**         | After 2 rounds without convergence the Moderator escalates to the user rather than looping                          |

### Not enforceable via prompts — known limitations

| Guardrail                   | Why it's not possible                                                                       |
| --------------------------- | ------------------------------------------------------------------------------------------- |
| **Token cost per subagent** | Token counting requires code-level instrumentation, not available in a pure prompt approach |
| **Total session budget**    | Same reason — no runtime visibility into cumulative token spend                             |
| **Time per subagent**       | Time limits require a code wrapper with timeout logic around agent calls                    |

These limitations are inherent to running natively in Claude Code without an external framework. If hard cost and time controls become a requirement, this system would need to move to a framework like CrewAI or LangGraph where agent calls are wrapped in code.

For Milestone 1 the approximation via output length constraints is acceptable. This is a known constraint, not an oversight.

---

## Supplementary documents

- [`agents-v1.md`](./brainstorm/multi-agent-brainstorm-v1.md) — v1 persona definitions (tech-focused, reference only)
- [`agents-v2-updated.md`](./brainstorm/multi-agent-brainstorm-v2-updated.md) — v2 full persona definitions, report structure, flow **(current build target)**
- [`agents-v3-concept.md`](./brainstorm/multi-agent-brainstorm-v3-concept.mdagents-v3-concept.md) — v3 concept notes (Milestone 2, future)
- `agents-v4-concept` — v4 concept notes (Milestone 3, future — PRINCE2 artifact agent)

---

## Current build target — Milestone 1 (v2)

**Agents**: Change Advocate, Status Quo Guardian, User Voice, Pragmatist, Risk Analyst, Moderator

**Domain**: Business value + stakeholder impact (technology deliberately absent)

**Deadlock**: Always escalate to user

**Output**: Structured summary of all positions + recommendation → feeds into OpenSpec proposal.md

**Runs**: Natively in Claude Code via subagent yaml definitions, no external framework, no API keys, works within Claude Pro subscription
