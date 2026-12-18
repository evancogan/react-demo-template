# 16. What happens when a diff exceeds 100 lines?

Date: 2026-12-14
Status: Accepted

## Context

[ADR 0012](0012-code-review-on-large-diffs.md) required review before opening
a large PR. On [Storefront PR #60](https://github.com/evancogan/storefront-demo/pull/60#issuecomment-7488989836),
the local review failed and the hosted reviewer needed a PR URL.

## Decision

Count additions plus deletions across the full PR, excluding Markdown and
`package-lock.json`. **Dedicated review is optional at 100 counted lines and
required at 101.** Only the local draft check can defer a required review.
CI applies the same rule to draft and ready PRs.

The template will implement CI enforcement in
[issue #106](https://github.com/evancogan/react-demo-template/issues/106).
The local `check:pr` command is a separate planned follow-up. The table
describes how both checks should behave.

| Scenario                                                                | Default local | Local draft | CI draft | CI ready |
| ----------------------------------------------------------------------- | ------------- | ----------- | -------- | -------- |
| 100 counted lines plus 600 excluded, review unchecked with a reason     | Pass          | Pass        | Pass     | Pass     |
| 101 lines, hosted review pending                                        | Fail          | Pass        | Fail     | Fail     |
| 101 lines, review checked but report missing                            | Fail          | Fail        | Fail     | Fail     |
| 101 lines, completed local or hosted review with report and checked box | Pass          | Fail        | Pass     | Pass     |
| Missing issue link or unavailable diff, at any size                     | Fail          | Fail        | Fail     | Fail     |

## Consequences

- **Default local check** — Complete any required full-diff review before
  opening the PR. Under “What changed”, use `Review tool:` to name the tool
  and `Review findings:` to list each finding with its fix or reason for
  deferral. If there were no findings, write `Review findings: none`. Tick
  the review item and run `npm run check:pr -- <file>` on the saved description.
- **Local draft check** — If local review fails or the reviewer needs a PR
  URL, leave the item unchecked with `(hosted review pending)`. Run
  `npm run check:pr -- --draft <file>`, open a draft and request hosted review.
  Request a fresh review after each push. CI fails while review is pending.
- **Before marking the draft ready** — Link the completed hosted review for
  the current head commit, finish the report, tick the item and rerun the
  default check. CI checks the declaration and report. The human reviewer
  verifies the link and commit and gives final approval.
