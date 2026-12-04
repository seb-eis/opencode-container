---
name: Git Workflow
description: Branching, commit hygiene, and merge discipline. Use when creating branches, committing, opening PRs, or merging.
---

# Git Workflow

## Branches

- Follow the project's branch model (for example a step or feature branch per change).
- Never commit directly to a shared default branch without explicit approval.
- Check `git worktree list` before switching branches; other agents may have active worktrees.
- Treat uncommitted changes and unfamiliar branches as another agent's work. Do not delete or overwrite them.

## Commits

- Keep commits focused and atomic; one logical change per commit.
- Write messages that state the *why*, not just the *what*.
- Use the project's documentation-only commit convention when one exists.
- Never put secrets, tokens, or private data in a commit.

## Merging and tags

- Never merge into a shared branch or create release tags without explicit human approval.
- Reviewers do not merge, tag, push shared branches, or delete branches.

## Pull requests

- Open a PR from the working branch. Link the relevant issue, task, or record.
- Keep the PR diff reviewable; split large changes.

## Recovery

- Prefer `git stash` or a new branch over destructive resets.
- Use `git reflog` to recover lost commits. Never force-push shared branches.