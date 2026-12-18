# Agent instructions

Rules for any AI agent working in this repo. Read only what your task needs:
this file, the issue, the files in its "Where" section, and the template
you're filling in. Read an ADR in `docs/adr/` only if the issue links it.

Read the issue with the GitHub tool `issue_read`. Take the owner and repo from
`git remote -v`; don't type them from memory.

## Project

A React + TypeScript template, built with Vite and tested with Vitest. Every
demo project starts from this repo.

## Commands

- `npm ci` installs exact package versions. Use it on a fresh copy.
- `npm run dev` starts the dev server.
- `npm run format` formats all files with Prettier.
- `npm run check` runs every CI check: format, lint, typecheck, tests, build.

## Rules

- Work on one issue at a time. Run `git switch main` and `git pull --ff-only`
  to update `main`. With the GitHub CLI signed in, run
  `bash scripts/start-issue.sh <number>`. It checks that the issue is open and
  labeled `ready` before creating and switching to `issue-<number>` from
  `origin/main`. Never commit to `main`.
- Only change the files listed in the issue's "Where" section.
- Change a `ready` issue's "Where" or "Done when" only when @evancogan asks.
  On each changed item, link to the request or write "in the agent session"
  if the request came through chat.
- Never edit or delete a test to make it pass. If a test looks wrong, stop and
  say so.
- Don't add, remove or upgrade packages unless the issue asks for it.
- TypeScript stays on version 6 (ADR 0001).
- Templates are read-only. Copy `.github/pull_request_template.md` into the
  pull request's description, or a file from `.github/ISSUE_TEMPLATE/` into the
  issue's body, and fill it in there. Never edit the template files unless the
  issue's "Where" lists them.
- In the pull request's description, fill in every section and follow the
  checklist rule. Say plainly what you didn't finish or couldn't verify.
- When the change is done, commit it, push the branch and open a pull request.
- Count additions plus deletions across the full PR, excluding Markdown
  and the root `package-lock.json`. At 100 lines or fewer, you can leave the
  dedicated review item unchecked with a reason. At 101 or more, run a
  dedicated full-diff review before opening the PR. Reading your own diff
  alone does not qualify. Under "What changed", name the review tool and
  report each finding with its fix or reason for deferral, or report none.
- If local review fails or the reviewer needs a PR URL, open a draft with
  the review item unchecked and append `(hosted review pending)`. Request a
  hosted full-diff review and repeat after every push. CI fails while the
  required review is pending, even on drafts. Before marking ready, link
  the completed result for the current head commit under "What changed",
  finish the report and tick the item. The human reviewer verifies the
  link and commit and gives final approval.
- Never force-push. If a push is rejected, stop and say so.
- Never merge a pull request. A human merges after review.
- Only work on issues labeled `ready`. If an issue isn't labeled `ready`,
  stop and say so.
- When you write an issue, label it `proposed`, never `ready`.
- Include an `## AI attribution` section in every pull request and issue you
  open, including bug reports. Use one `Agent:` line for the tool name and one
  `Model:` line for the model it reports. If the tool does not expose the
  model, use `Model: Not exposed by the tool`.

## Commit attribution

Credit only tools that contributed to the commit. Put a `Co-authored-by`
trailer for each one in the last paragraph of the commit message, after a
blank line. Use the tool's GitHub identity. For Codex, use this trailer.

```
Co-authored-by: Codex <noreply@openai.com>
```

People who used no AI can omit the PR attribution section and the trailers.
When a PR declares an `Agent:`, the description check requires a well-formed
trailer on every non-merge commit. It checks only the format.

Before a squash merge, the person merging must check that the final message
preserves all `Co-authored-by` trailers. CI cannot see that message.

## When to stop and ask

- You can't read the issue. Don't guess what it says.
- The fix needs a file that isn't listed in the issue's "Where".
- The issue can be read two ways that lead to different code.
- `npm run check` still fails after three attempts at a fix.
- A test fails and the test itself looks wrong.
- The task would mean adding or upgrading a package, or going against an ADR.
