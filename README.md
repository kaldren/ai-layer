# AI Layer

> **Archived demo.** This repo is kept for reference and is no longer maintained. To use the workflows, fork it and point your app repo at your fork.

AI Layer is a reusable set of AI tooling for coding agents such as Claude Code: agents, skills, hooks, reference docs and MCP server configuration. Drop it into a project to give the agents shared context and repeatable workflows.

## Structure

| Path | Purpose |
| --- | --- |
| `.claude/agents/` | Subagent definitions |
| `.claude/skills/` | Skills and slash-command workflows |
| `.claude/hooks/` | Hooks that run before or after tool calls |
| `.claude/references/` | Reference docs the agents read for context |
| `.mcp.json` | MCP servers the agents can use (GitHub) |
| `.github/workflows/` | Reusable AI SDLC workflows that app repos call |
| `templates/app-repo/` | Files to copy into an app repo |
| `scripts/` | Setup scripts |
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

## AI SDLC flow

Labels move each issue from one step to the next:

1. You open an **Intent** issue. The `prd-writer` agent writes a PRD into it (`prd-review`).
2. You add the label **`approved`**. This is the only manual step.
3. The `planner` agent creates ordered tickets. Only the first one gets `ready`.
4. The `developer` agent opens a PR. The `reviewer` agent either approves it and turns on auto-merge, or requests changes (max 2 rounds, then `needs-human`).
5. When a merge closes a ticket, the next ticket gets `ready`. When the last one closes, the PRD issue closes.
6. A push to main deploys: either your `deploy-command`, or the step waits for a host that deploys from git (`deploy-wait-for: Vercel`). Then it checks `health-path` on the live URL. If anything fails, a bug intent is opened.

### Plug in an app repo

1. Create a GitHub App with read/write on contents, issues, pull requests and workflows. Install it on the app repo.
2. Add these secrets to the app repo: `AI_LAYER_APP_ID` and `AI_LAYER_APP_PRIVATE_KEY`. For Claude, the default is keyless: set the repo variables `ANTHROPIC_FEDERATION_RULE_ID`, `ANTHROPIC_ORGANIZATION_ID` and `ANTHROPIC_SERVICE_ACCOUNT_ID` (Console → Settings → Workload identity; rule subject prefix `repo:<owner>/`). The fallback is an `ANTHROPIC_API_KEY` or `CLAUDE_CODE_OAUTH_TOKEN` secret, which takes precedence when set.
3. Copy `templates/app-repo/.github/` into the app repo, then set `deploy-command` in its `ai-sdlc.yml`.
4. Run `scripts/setup-labels.sh owner/repo`.
5. In the repo settings, turn on auto-merge. Protect main with your CI as a required check, and require no approvals: an app can't approve its own PR.
