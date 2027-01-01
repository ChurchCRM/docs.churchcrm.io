#!/usr/bin/env bash
set -euo pipefail

case "${1:-}" in
  ''|--dry-run) ;;
  *) echo "Usage: bash scripts/merge-green-prs.sh [--dry-run]" >&2; exit 2 ;;
esac
if (( $# > 1 )); then
  echo "Usage: bash scripts/merge-green-prs.sh [--dry-run]" >&2
  exit 2
fi

repo=ChurchCRM/docs.churchcrm.io
prs=$(gh pr list --repo "$repo" --state open --limit 1000 \
  --json number,headRefOid,isDraft,mergeable,mergeStateStatus,statusCheckRollup \
  --jq '
    sort_by(.number)[] |
    if .isDraft then [.number, "skip", "draft"]
    elif ([.statusCheckRollup[] | select(.workflowName == "Docs CI" and .name == "Validate Docusaurus site")] |
      length == 0 or any(.[]; .status != "COMPLETED" or .conclusion != "SUCCESS"))
      then [.number, "skip", "site CI is missing or has not passed"]
    elif .mergeable == "CONFLICTING" or .mergeStateStatus == "DIRTY"
      then [.number, "skip", "merge conflict"]
    else [.number, "merge", .headRefOid]
    end | @tsv')

if [[ -z "$prs" ]]; then
  echo "No open pull requests."
  exit 0
fi

failed=0
while IFS=$'\t' read -r number action detail; do
  if [[ "$action" == skip ]]; then
    printf '#%s skipped: %s\n' "$number" "$detail"
  elif [[ "${1:-}" == --dry-run ]]; then
    printf '#%s would merge\n' "$number"
  elif gh pr merge "$number" --repo "$repo" --squash --match-head-commit "$detail"; then
    printf '#%s merge accepted\n' "$number"
  else
    printf '#%s merge failed\n' "$number" >&2
    failed=1
  fi
done <<< "$prs"
exit "$failed"
