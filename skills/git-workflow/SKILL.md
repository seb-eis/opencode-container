---
name: Git Workflow
description: Branching, commit hygiene, and merge discipline. Use when creating branches, committing, opening PRs, or merging.
---

# Git Workflow

## Branches

- Follow the project's branch model (for example a feature branch per change).
- Never commit directly to a shared default branch without explicit approval.
- Use a descriptive branch name, optionally namespaced (for example `agent/<topic>` or `<initials>/<topic>`).
- Check `git worktree list` before switching branches; other agents may have active worktrees.
- Treat uncommitted changes and unfamiliar branches as another agent's work. Do not delete or overwrite them.

## Commits

- Keep commits focused and atomic; one logical change per commit.
- Write an imperative subject line, then a body that states the *why* and any trade-offs.
- Link the issue, task, or record in the body or a trailer when the project uses one.
- Use the project's documentation-only commit convention when one exists.
- Never put secrets, tokens, or private data in a commit.
- Run the project's commit hooks, signing, or message checks rather than bypassing them.

## Merging, rebasing, and tags

- Follow the project's merge or rebase policy; do not rewrite published history without approval.
- Resolve conflicts by understanding both sides; rerun the affected checks after resolving.
- Never merge into a shared branch or create release tags without explicit human approval.
- Reviewers do not merge, tag, push shared branches, or delete branches unless the project assigns that authority.
- Record release notes or changelog entries through the project's process.

## Pull requests

- Open a PR from the working branch. Link the relevant issue, task, or record.
- State the problem, the approach, the evidence, and any remaining risk.
- Keep the PR diff reviewable; split large or unrelated changes.
- Respond to review findings; do not force-push over an active review without coordination.

## Recovery

- Prefer `git stash` or a new branch over destructive resets.
- Use `git reflog` to recover lost commits. Never force-push shared branches.
- Before destructive operations, confirm the target and take a backup ref or note the commit hash.

## Output

Report the branch, commits, PR or merge result, checks run, and any unresolved conflict or approval requested.
