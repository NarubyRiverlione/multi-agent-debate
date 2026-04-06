# Project Rules

## Agents

The debate personas live in `.claude/agents/`. Edits here are local to this repo and will **not** take effect globally until published.

After modifying any agent file, remind the user to run:

```bash
./scripts/publish-agents.sh
```

This copies all agents to `~/.claude/agents/` so Claude Code picks them up in all projects.

**Never run `publish-agents.sh` without explicit user confirmation.** Always prompt first — the script overwrites global agents and affects all projects.

## Commands

The slash commands live in `.claude/commands/`. Edits here are local to this repo and will **not** take effect globally until published.

After modifying any command file, remind the user to run:

```bash
./scripts/publish-commands.sh
```

This copies all commands to `~/.claude/commands/` so Claude Code picks them up in all projects.

**Never run `publish-commands.sh` without explicit user confirmation.** Always prompt first — the script overwrites global commands and affects all projects.
