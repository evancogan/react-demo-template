# 12. Run automated code review on large diffs

Date: 2026-11-18
Status: Superseded by [ADR 0016](0016-what-happens-when-a-diff-exceeds-100-lines.md)

## Context

The repository owner reviews each pull request against its issue and gives
final approval (ADRs 0005 and 0006). Automated review can catch missed edge
cases and weak tests. A model reviewing its own work can also repeat its
original misunderstanding of the issue.

On small changes such as the copy edits in
[Storefront PR #2](https://github.com/evancogan/storefront-demo/pull/2),
human review alone was enough.

## Decision

Storefront originally required the agent to run `/code-review` before opening
a PR with more than 100 changed lines, excluding Markdown and
`package-lock.json`. The agent had to list the findings in the PR description
and explain how each was fixed or why it was deferred.

## Consequences

The checklist gave the owner a record of the review. CI checked whether the
author answered the checklist item. The owner judged the findings and made
the merge decision.

Requiring review before opening a PR ruled out reviewers that need a PR URL.
ADR 0016 introduced a draft PR procedure for that case.
