# Documentation agent entry point

Read [.agents/DOCS_GUIDE.md](.agents/DOCS_GUIDE.md) first; it owns release branches,
tracking conventions, publishing and media rules. Load only the task-specific card
under `.agents/skills/`, and use its task-first docs voice with exact released UI labels.

Read [the shared AI operating model](https://github.com/ChurchCRM/CRM/blob/master/docs/contributing/ai-operating-model.md) for ownership and approval boundaries.
Claude Code owns complex engineering/docs; Codex or Copilot implements scoped changes.
The role guide is proposed in a companion CRM PR; it does not override DOCS_GUIDE.
Do not add a second capture engine or commit new screenshot/video files here.

## Stacked pull requests

Docs work is usually a single PR, or a direct commit to a release-docs
branch per DOCS_GUIDE. When docs work is genuinely sequential across
PRs, where a later PR needs an earlier PR's content, build it as a
stack rather than flat PRs against the base branch: part 1 targets the
base branch, each later part targets its parent part's branch, 2-3
parts max, and only the bottom PR absorbs merges from the base branch.
Never stack unrelated changes. The full rules live in ChurchCRM/CRM's
git workflow guidance (`.agents/skills/churchcrm/git-workflow.md`,
"Stacked pull requests"), following GitHub's guide: https://docs.github.com/en/pull-requests/how-tos/create-pull-requests/creating-stacked-pull-requests
