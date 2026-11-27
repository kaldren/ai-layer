# AI Layer

AI Layer is a reusable set of AI tooling for coding agents such as Claude Code: agents, skills, hooks, reference docs and MCP server configuration. Drop it into a project to give the agents shared context and repeatable workflows.

## Structure

| Path | Purpose |
| --- | --- |
| `.claude/agents/` | Subagent definitions |
| `.claude/skills/` | Skills and slash-command workflows |
| `.claude/hooks/` | Hooks that run before or after tool calls |
| `.claude/references/` | Reference docs the agents read for context |
| `.mcp.json` | MCP servers the agents can use (GitHub) |
| `.github/workflows/` | CI workflows, such as automated review |
| `diagrams/` | Architecture and workflow diagrams |

## MCP servers

`.mcp.json` registers these servers for Claude Code at project scope:

| Server | Endpoint | Auth |
| --- | --- | --- |
| `github` | `https://api.githubcopilot.com/mcp/` (GitHub's hosted MCP server) | `GITHUB_PERSONAL_ACCESS_TOKEN` env var |

Set the token before starting Claude Code. The token is read from the environment and never stored in the repo:

```sh
export GITHUB_PERSONAL_ACCESS_TOKEN="$(gh auth token)"   # or a fine-grained PAT
```

Claude Code asks you to approve project MCP servers the first time it opens the project. Run `/mcp` to check the connection.

## Status

The folder structure and the GitHub MCP server are in place. Agents, skills and hooks will be added later.
