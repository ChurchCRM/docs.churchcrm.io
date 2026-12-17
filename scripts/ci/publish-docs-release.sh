#!/usr/bin/env bash
# Point the docs site at a published ChurchCRM version. This script stages
# branches and milestones only: it never opens or merges a pull request.
# Hazel opens the release rollup and API pin pull requests herself and merges
# them under the CodeRabbit approval rule.
# Milestones: Current (the latest published release; the only one that may merge into main) and one
# x.y.z milestone per upcoming version. Publishing VERSION moves its open items into Current.
#
# The next release starts with its API pin already staged: when the publish run
# creates release-docs/<NEXT>, it also stages the crm-release.json pin branch
# for <NEXT>, so the pin waits ready for Hazel to open its pull request instead
# of being created at release time.
#
# Required: GH_TOKEN with contents and issues access to the docs repo.
# VERSION: stable x.y.z release tag.
# MERGE: true when the release is published (rotate milestones, stage for the
# published release), false to only stage the pin branch and milestones.
# NEXT_VERSION: optional upcoming version. Blank, invalid or not newer than VERSION means the next patch.
set -euo pipefail

: "${GH_TOKEN:?GH_TOKEN is required}"
: "${VERSION:?VERSION is required}"
DOCS_REPO="${DOCS_REPO:-ChurchCRM/docs.churchcrm.io}"
MERGE="${MERGE:-false}"

if ! [[ "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "::error::VERSION must be a stable x.y.z tag. Found: $VERSION" >&2
  exit 1
fi

ensure_milestone() {
  local title="$1" description="$2"
  local number
  number=$(gh api --paginate "repos/${DOCS_REPO}/milestones?state=all&per_page=100" \
    --jq ".[] | select(.title == \"$title\") | .number" | head -n 1)
  if [ -z "$number" ]; then
    number=$(gh api "repos/${DOCS_REPO}/milestones" --method POST \
      -f title="$title" -f description="$description" --jq '.number')
    echo "Created docs milestone #$number ($title)"
  else
    gh api -X PATCH "repos/${DOCS_REPO}/milestones/$number" -f state=open --silent
    echo "Docs milestone $title already exists (#$number)"
  fi
}

milestone_number() {
  gh api --paginate "repos/${DOCS_REPO}/milestones?state=open&per_page=100" \
    --jq ".[] | select(.title == \"$1\") | .number" | head -n 1
}

NEXT_VERSION="${NEXT_VERSION:-}"
if ! [[ "$NEXT_VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] \
  || [ "$(printf '%s\n%s\n' "$VERSION" "$NEXT_VERSION" | sort -V | tail -n 1)" != "$NEXT_VERSION" ] \
  || [ "$NEXT_VERSION" = "$VERSION" ]; then
  NEXT_VERSION="${VERSION%.*}.$(( 10#${VERSION##*.} + 1 ))"
fi

ensure_milestone "Current" "Docs for the latest published ChurchCRM release. The only milestone that may merge into main."
if [ "$MERGE" != "true" ]; then
  ensure_milestone "$VERSION" "Docs for ChurchCRM $VERSION. Merges into release-docs/$VERSION, never main."
fi
ensure_milestone "$NEXT_VERSION" "Docs for ChurchCRM $NEXT_VERSION. Merges into release-docs/$NEXT_VERSION, never main."

# Publishing VERSION makes its docs the released docs: the open items on the VERSION milestone move
# to Current and the VERSION milestone closes. Only runs when the release is published (MERGE=true).
rotate_version_into_current() {
  local current from number
  current=$(milestone_number "Current")
  from=$(milestone_number "$VERSION")
  [ -z "$current" ] || [ -z "$from" ] && return 0
  while read -r number; do
    [ -z "$number" ] && continue
    gh api -X PATCH "repos/${DOCS_REPO}/issues/$number" -F milestone="$current" --silent
    echo "Moved #$number from $VERSION to Current."
  done < <(gh api --paginate "repos/${DOCS_REPO}/issues?state=open&milestone=${from}&per_page=100" --jq '.[].number')
  gh api -X PATCH "repos/${DOCS_REPO}/milestones/$from" -f state=closed --silent
  echo "Closed docs milestone $VERSION."
}

# The next release's docs start from the main that now holds this release's docs.
ensure_next_docs_branch() {
  local branch="release-docs/${NEXT_VERSION}" sha
  if git ls-remote --exit-code --heads origin "$branch" > /dev/null 2>&1; then
    echo "Branch $branch already exists."
    return 0
  fi
  sha=$(gh api "repos/${DOCS_REPO}/git/ref/heads/main" --jq '.object.sha')
  gh api "repos/${DOCS_REPO}/git/refs" -f ref="refs/heads/${branch}" -f sha="$sha" --silent
  echo "Created $branch from main (${sha:0:12})."
}

# Stage the next release's API pin at the same moment its docs branch is
# created. The pin branch waits (milestoned to the next version) until that
# release publishes, when Hazel opens and merges its pull request.
stage_next_pin() {
  local pinned
  pinned=$(gh api "repos/${DOCS_REPO}/contents/crm-release.json?ref=main" --jq '.content' | base64 -d | jq -r '.version')
  if [ "$pinned" = "$NEXT_VERSION" ]; then
    echo "Docs pin is already at $NEXT_VERSION."
    return 0
  fi
  LATEST="$NEXT_VERSION" MILESTONE="$NEXT_VERSION" ./scripts/ci/open-pin-pr.sh
}

if [ "$MERGE" = "true" ]; then
  rotate_version_into_current
  pr_milestone="Current"
else
  pr_milestone="$VERSION"
fi

stage_pin() {
  local pinned newer
  pinned=$(gh api "repos/${DOCS_REPO}/contents/crm-release.json?ref=main" --jq '.content' | base64 -d | jq -r '.version')
  echo "Docs pin is $pinned. Requested version is $VERSION."

  if [ "$pinned" != "$VERSION" ]; then
    newer=$(printf '%s\n%s\n' "$pinned" "$VERSION" | sort -V | tail -n 1)
    if [ "$newer" != "$VERSION" ]; then
      echo "::error::Refusing to move the docs pin backwards from $pinned to $VERSION." >&2
      exit 1
    fi
    LATEST="$VERSION" MILESTONE="$pr_milestone" ./scripts/ci/open-pin-pr.sh
  fi
}

# Product docs for a release merge into release-docs/<version> as they are
# approved. That branch reaches main as one pull request, opened by Hazel.
docs_branch="release-docs/${VERSION}"
docs_pr=""
if git ls-remote --exit-code --heads origin "$docs_branch" > /dev/null 2>&1; then
  docs_pr=$(gh pr list --repo "$DOCS_REPO" --base main --head "$docs_branch" --state open --json number --jq '.[0].number // ""')
  if [ -z "$docs_pr" ]; then
    ahead=$(git rev-list --count "origin/main..origin/${docs_branch}")
    if [ "$ahead" = "0" ]; then
      echo "Branch $docs_branch is already contained in main."
    else
      echo "::notice::Hazel: open the release docs rollup pull request — head: ${docs_branch}, base: main, title: \"docs: ChurchCRM ${VERSION}\", milestone: ${pr_milestone}. Body: Every product docs pull request for ChurchCRM ${VERSION}, merged into \`${docs_branch}\` as it was approved."
    fi
  else
    echo "::notice::Release docs rollup pull request #${docs_pr} (${docs_branch} -> main) is open. Hazel: merge it under the CodeRabbit approval rule."
  fi
fi

if [ "$MERGE" != "true" ]; then
  stage_pin
  echo "MERGE is not true. The pin branch is staged; Hazel opens its pull request when the release is published."
  exit 0
fi

if [ -n "$docs_pr" ]; then
  # Stage the pin branch from the current main.
  git fetch --quiet origin main
  git checkout --quiet -B main origin/main
fi
stage_pin

ensure_next_docs_branch
stage_next_pin

gh workflow run "Deploy to GitHub Pages" --repo "$DOCS_REPO" --ref main || echo "Deploy dispatch was not accepted. A token push to main still starts it."
echo "Docs for ChurchCRM $VERSION are staged. Hazel opens and merges the pull requests."
