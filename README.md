# Multi-Agent Brainstorm Debate System

A structured debate layer that runs before any spec or planning tool. Drop in a brainstorm file, get back a multi-perspective analysis and a clear recommendation.

## Commands

| Command | Personas | Use for |
|---|---|---|
| `/debat <file>` | Change Advocate · Status Quo Guardian · User Voice · Pragmatist · Risk Analyst | Product decisions, process changes, strategic initiatives |
| `/debat-technical <file>` | Tech Enthusiast · Conservative Engineer · Pragmatic Engineer | Architecture decisions, migrations, framework choices |
| `/debat-tech <file>` | _(alias for `/debat-technical`)_ | |

Results are written to `<input-file>-result.md` in the same directory.

## Usage

```bash
/debat debates/my-idea.md
/debat-technical debates/my-architecture-decision.md
```

See [overview.md](./overview.md) for design decisions, guardrails, and roadmap.
