#!/usr/bin/env bash
# Creates the AI SDLC labels in a repo. Usage: scripts/setup-labels.sh owner/repo
set -euo pipefail
repo="${1:?usage: $0 owner/repo}"
while IFS='|' read -r name color desc; do
  gh label create "$name" --repo "$repo" --color "$color" --description "$desc" --force
done <<'LABELS'
intent|1d76db|Feature idea; the PRD agent picks it up
prd-review|fbca04|PRD written; waiting for your approval
approved|0e8a16|You approved the PRD; the planner creates tickets
in-progress|c5def5|Being built
ticket|5319e7|A ticket made from a PRD
ready|0e8a16|The developer agent picks it up
blocked|d4c5f9|Waits for an earlier ticket
ai-pr|1d76db|PR opened by the developer agent
changes-requested|e99695|The reviewer wants changes
needs-human|b60205|Agents gave up; needs you
bug|d73a4a|Something is broken
LABELS
