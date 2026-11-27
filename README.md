# AI Layer

AI Layer is a reusable set of AI tooling for coding agents such as Claude Code: agents, skills, hooks, reference docs and MCP server configuration. Drop it into a project to give the agents shared context and repeatable workflows.

## Structure

| Path | Purpose |
| --- | --- |
| `.claude/agents/` | Subagent definitions |
| `.claude/skills/` | Skills and slash-command workflows |
| `.claude/hooks/` | Hooks that run before or after tool calls |
| `.claude/references/` | Reference docs the agents read for context |
| `.github/workflows/` | CI workflows, such as automated review |
| `diagrams/` | Architecture and workflow diagrams |

## Status

The folder structure is in place. Agents, skills, hooks and MCP servers will be added later.
