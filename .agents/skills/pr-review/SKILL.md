---
name: pr-review
description: Review a ChurchCRM docs pull request for release workflow and reader voice. Use when reviewing, editing, or opening a pull request in docs.churchcrm.io.
---

# Docs pull request review

Read `.agents/DOCS_GUIDE.md` for the milestone convention. This skill is the review checklist. For remote PRs, check the target branch’s current guide and workflows; a local checkout or a previously loaded skill can be stale.

Review multiple docs pull requests in one session. Record the head SHA and assess each pull request independently against its own diff, product behavior, and release target.

## Which system is this?

Do not mix them in one pull request.

| The code | The docs pull request |
|---|---|
| Merged and in a published ChurchCRM release | Milestone is Current. It may merge when CI is green. |
| Merged, but the release is not published yet | Milestone is that upcoming version (for example `7.8.3`). Base is `release-docs/<version>`, not `main`. It merges into that branch when approved, and the branch reaches `main` after the release. |
| Not merged | Do not document it. |

A `ci`, `repo-maintenance`, `infrastructure`, or `dependencies` label is only for work that does not describe product behavior. Those pull requests have no milestone.

## Voice

The reader is a church administrator or the person who runs the server. Match the ChurchCRM marketing site: warm, practical, and plain. Speak like someone helping a church, not selling software.

Write the current screen and the current task. Name the menu and the button.

Do not write:

- A pitch: world-class, empower, seamlessly, unlock, vendor lock-in, "God's people deserve"
- "If you are reading this on the GitHub Wiki" or any line that explains where the manual moved
- "Whether you are a small church or…" and other filler that could describe any product
- "Since 7.8.0", "As of 7.8.0" or "New in 7.8.0". The navbar and footer state which release the docs describe. Say what the screen does now
- Developer material: endpoint tables, plugin internals, release process

Say the limit when there is one. Use "you" for their church. Use "we" only for the ChurchCRM project.

## Before approving

- The steps match merged CRM code. For `main`, verify that code is in the published CRM release; for a release branch, verify it targets that release
- Links point at docs pages, not the CRM wiki, for user and admin tasks
- No image or video file is added. A screenshot is a link to `https://cdn.churchcrm.io/screenshots/en/desktop/<name>.png`. On a `release-docs/*` PR the name may not be on the CDN yet: ask where the capture is (a CRM spec or the capture issue). `scripts/check-visuals.mjs` enforces the rest
- A product pull request has the right milestone and no maintenance label
- The `Validate Docusaurus site` check is green. Confirm the milestone or maintenance label by hand; CI does not verify release eligibility. CDN-manifest misses are warnings, so confirm release captures are live before merging to `main`. An admin may still merge without waiting. CodeRabbit comments are review notes. They do not block a merge.
