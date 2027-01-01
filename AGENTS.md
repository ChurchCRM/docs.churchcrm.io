# Documentation agent entry point

Read [.agents/DOCS_GUIDE.md](.agents/DOCS_GUIDE.md) first; it owns release branches,
tracking conventions, publishing and media rules. Load only the task-specific card
under `.agents/skills/`, and use its task-first docs voice with exact released UI labels.
Before relying on a skill or workflow, read the copy in this checkout and check
whether the checkout is current. When reviewing a remote PR, check the target
branch's current guide and workflows as well; a stale checkout or previously
loaded skill may describe checks that no longer exist.

For a PR into `main`, verify its release milestone or maintenance label by hand
and check the documented behavior against a published CRM release. The site
build does not verify release eligibility. Follow the PR review card for the
remaining checks and do not treat a green build as proof that the content shipped.
When a maintainer explicitly asks to batch merge based on CI alone, use the
[merge-green-prs skill](.agents/skills/merge-green-prs/SKILL.md).

Read [the shared AI operating model](https://github.com/ChurchCRM/CRM/blob/master/docs/contributing/ai-operating-model.md) for ownership and approval boundaries.
Claude Code owns complex engineering/docs; Codex or Copilot implements scoped changes.
The role guide is proposed in a companion CRM PR; it does not override DOCS_GUIDE.
Do not add a second capture engine or commit new screenshot/video files here.

## Stacked pull requests

Docs work is usually a single PR targeting the branch described in
DOCS_GUIDE. When docs work is genuinely sequential across
PRs, where a later PR needs an earlier PR's content, build it as a
stack rather than flat PRs against the base branch: part 1 targets the
base branch, each later part targets its parent part's branch, 2-3
parts max, and only the bottom PR absorbs merges from the base branch.
Never stack unrelated changes. The full rules live in ChurchCRM/CRM's
git workflow guidance (`.agents/skills/churchcrm/git-workflow.md`,
"Stacked pull requests"), following GitHub's guide: https://docs.github.com/en/pull-requests/how-tos/create-pull-requests/creating-stacked-pull-requests
