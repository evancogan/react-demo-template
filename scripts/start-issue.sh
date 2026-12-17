#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 || ! $1 =~ ^[1-9][0-9]*$ ]]; then
  printf 'Usage: bash scripts/start-issue.sh <issue-number>\n' >&2
  exit 2
fi

issue=$1
origin=$(git remote get-url origin)
case "$origin" in
  https://github.com/*) repo=${origin#https://github.com/} ;;
  git@github.com:*) repo=${origin#git@github.com:} ;;
  ssh://git@github.com/*) repo=${origin#ssh://git@github.com/} ;;
  *)
    printf 'Expected a GitHub.com origin remote.\n' >&2
    exit 2
    ;;
esac
repo=${repo%.git}
if [[ ! $repo =~ ^[A-Za-z0-9-]+/[A-Za-z0-9_.-]+$ ]]; then
  printf 'Expected a GitHub repository in owner/name form.\n' >&2
  exit 2
fi

ready=$(gh api "repos/$repo/issues/$issue" \
  --jq '(.state == "open") and (.pull_request == null) and any(.labels[]; .name == "ready")')
if [[ $ready != true ]]; then
  printf 'Issue #%s must be open and labeled ready.\n' "$issue" >&2
  exit 1
fi

git switch --no-track -c "issue-$issue" origin/main
