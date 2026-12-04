---
name: Git Workflow
description: Branching, commit hygiene, and merge discipline. Use when creating branches, committing, opening PRs, or merging.
---

# Git Workflow

## Branches

- Work on the appropriate step branch; never commit directly to `main` without explicit human approval.
- Check `git worktree list` before switching branches; other agents may have active worktrees.
- Treat uncommitted changes and unfamiliar branches as another agent's work. Do not delete or overwrite them.

## Commits

- Keep commits focused and atomic; one logical change per commit.
- Write messages that state the *why*, not just the *what*.
- Use `[skip ci]` in the commit message for documentation-only commits and merges.
- Never put secrets, tokens, or private data in a commit.

## Merging and tags

- Never merge into `main` or create release tags without explicit human approval.
- Reviewers do not merge, tag, push `main`, or delete branches.

## Pull requests

- Open a PR from the step branch. Link the step page and audit record.
- Keep the PR diff reviewable; split large changes.

## Recovery

- Prefer `git stash` or a new branch over destructive resets.
- Use `git reflog` to recover lost commits. Never force-push shared branches.