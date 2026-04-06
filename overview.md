# Multi-Agent Brainstorm Debate System — Overview

## Intent

Most ideas fail not because they were poorly executed but because they were never properly challenged before execution began. This system is a structured brainstorm debate layer that runs **before** any spec or planning tool is involved.

The goal is to stress-test an idea from multiple genuinely distinct perspectives before committing to a direction. Not to find consensus for its own sake, but to surface the real tensions, risks, and opportunities that a single-perspective brainstorm would miss.

The output feeds directly into a spec tool (e.g. OpenSpec) as a well-reasoned proposal — not a vague idea, not a one-sided pitch.

---

## How it works

A **Moderator** receives a brainstorm topic from the user. It frames the question, spawns subagents — each with a distinct lens and a natural bias — and collects their positions independently. The Moderator synthesizes the positions, surfaces agreements and disagreements, and produces a structured recommendation.

If genuine deadlock exists after two rounds, the Moderator escalates to the user rather than forcing a false consensus.

The debate is dynamic — personas can be won over by strong arguments from others. When the Status Quo Guardian is persuaded, that means something. When the Risk Analyst finds no mitigation strategy, that also means something.

Two debate modes are available, each with its own framing and persona set.

---

## Debate modes

### `/debat` — Business debate (v2)

Frames the question in business terms — strips out technology framing. The question is whether this is the right thing to do, for whom, and at what cost. Technology decisions come later.

**5 personas:** Change Advocate · Status Quo Guardian · User Voice · Pragmatist · Risk Analyst

Use this for: product decisions, process changes, team workflow, build-vs-buy, strategic initiatives.

### `/debat-technical` (alias: `/debat-tech`) — Technical debate (v1)

Keeps implementation language. The question is framed in terms of architecture, trade-offs, maintainability, and technical risk.

**3 personas:** Tech Enthusiast · Conservative Engineer · Pragmatic Engineer

Use this for: architecture decisions, library/framework choices, migration strategies, technical design trade-offs.

Both modes follow the same two-round maximum structure and produce a result file in the same directory as the input.

---

## Design decisions

**Why subagents and not agent teams**
Personas report independently to the Moderator. They do not talk to each other directly. This preserves the independence of each perspective — the Change Advocate cannot convince the Guardian before the Moderator sees the raw positions. Lower token cost, cleaner architecture.

**Why two separate modes instead of one combined debate**
Business and technical framing produce genuinely different questions. A business debate strips technology out deliberately — the question is value, stakeholders, and timing. A technical debate keeps implementation language in — the question is architecture, risk, and trade-offs. Mixing them in a single debate muddies both. Running them separately gives cleaner, more actionable output.

**Why the Moderator holds no opinion**
The value of the system is in the tension between perspectives. A Moderator with an opinion would collapse that tension. Its job is to manage the process and synthesize honestly — not to pick a winner before the debate starts.

**Why 5 personas for business, 3 for technical**
The business debate covers five genuinely distinct angles: what do we gain, have we earned the right to change, does this help the person on the ground, can we realistically do this, and what could go wrong. The technical debate maps to three: what does the best solution look like, is this change justified, and what would a senior engineer actually build. Adding more personas in either mode would split existing perspectives rather than add new ones.

---

## Milestones

| Milestone | Version | Status | Description |
| --------- | ------- | ------ | ----------- |
| 1a | v2 | **shipped** | Business debate — Moderator + 5 personas, business analysis framing, `/debat` |
| 1b | v1 | **shipped** | Technical debate — Moderator + 3 personas, technical framing, `/debat-technical` |
| 2 | v3 | future | Corporate stakeholder model — Moderator dynamically selects relevant departments per topic from a pool (HR, Finance, Operations, Team Lead, Risk/Compliance) |
| 3 | v4 | future | PRINCE2 artifact agent — receives debate output and generates the appropriate PRINCE2 artifact (Project Brief or Business Case depending on stage) |

---

## Moderator Guardrails

The Moderator enforces the following guardrails during the debate. Not all guardrails are equally enforceable in a pure prompt-based approach — this distinction is called out explicitly.

### Enforceable via prompts

| Guardrail | Mechanism |
| --------- | --------- |
| **Max rounds** | Moderator is instructed to force closure after 2 rounds regardless of convergence |
| **Report structure compliance** | Moderator rejects any persona response that does not follow the 5-part format and treats missing sections as abstained |
| **Scope enforcement** | Moderator flags and discards reasoning that falls outside a persona's defined lens |
| **Output length** | Each persona is instructed to respond in no more than 300 words |
| **Deadlock escalation** | After 2 rounds without convergence the Moderator escalates to the user rather than looping |

### Not enforceable via prompts — known limitations

| Guardrail | Why it's not possible |
| --------- | --------------------- |
| **Token cost per subagent** | Token counting requires code-level instrumentation, not available in a pure prompt approach |
| **Total session budget** | Same reason — no runtime visibility into cumulative token spend |
| **Time per subagent** | Time limits require a code wrapper with timeout logic around agent calls |

These limitations are inherent to running natively in Claude Code without an external framework. If hard cost and time controls become a requirement, this system would need to move to a framework like CrewAI or LangGraph where agent calls are wrapped in code. The approximation via output length constraints is acceptable for the current scope.

---

## Supplementary documents

- [`multi-agent-brainstorm-v1.md`](./brainstorm/multi-agent-brainstorm-v1.md) — v1 original technical persona definitions
- [`multi-agent-brainstorm-v2-updated.md`](./brainstorm/multi-agent-brainstorm-v2-updated.md) — v2 full business persona definitions and flow
- [`multi-agent-brainstorm-v3-concept.md`](./brainstorm/multi-agent-brainstorm-v3-concept.md) — v3 concept notes (Milestone 2, future)
