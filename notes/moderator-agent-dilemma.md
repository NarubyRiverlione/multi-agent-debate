# Moderator Agent: Inline vs Dedicated Agent

## Current situation

The CEO/Moderator role is embedded directly in the slash commands (`debat.md`, `debat-technical.md`).
Persona agents are spawned as subagents during a debate session.

Flow: `command → persona agents`

## Option A: Keep moderator inline in commands

**Pros**
- Simpler — fewer files, less indirection
- Works today without changes

**Cons**
- Orchestration logic is duplicated across `debat.md` and `debat-technical.md`
- Any change to turn structure, synthesis format, or round count must be applied in multiple places
- Commands are large and harder to read

## Option B: Extract moderator into a dedicated agent

**Pros**
- Single source of truth for orchestration logic (turn structure, synthesis, formatting)
- Commands stay thin — they just pass topic + mode
- Reusable: a third variant (e.g., `/debat-product`) just calls the same moderator with different personas
- Easier to iterate on how debates run without touching command files

**Cons**
- Extra layer of indirection: `command → moderator agent → persona agents`
- Slightly more setup for a new debate session
- Agent context window starts fresh — moderator needs enough context passed in from the command

## Recommendation

Extract to a dedicated `moderator.md` agent once a third debate variant is added,
or when the orchestration logic diverges enough between existing variants to make
duplication painful.
