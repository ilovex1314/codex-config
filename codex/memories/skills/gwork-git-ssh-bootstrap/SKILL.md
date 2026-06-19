---
name: gwork-git-ssh-bootstrap
description: Continue Git push/submit work under G:\work when an SSH remote is already configured, especially if Git hits detected dubious ownership after a Windows account-context change.
argument-hint: "[repo-path]"
disable-model-invocation: true
user-invocable: false
allowed-tools:
  - Read
  - Grep
  - Bash
---

# G:\work Git SSH continuation

Use this when:
- The task is under `G:\work` and the repo already has an SSH remote.
- The agent is about to stall on push/submit because of approval assumptions.
- Git reports `detected dubious ownership` for a repo that moved between `CodexSandboxOffline` and `Administrator`.

Do not use this when:
- The repo is outside `G:\work`.
- The remote is unknown and would require guessing.
- The user asked only for planning with no Git execution.

Inputs / context to gather first:
1. Confirm the target repo path.
2. Read the current remote config and verify it is already an SSH remote.
3. Check whether Git is currently blocked by `detected dubious ownership`.
4. Search [MEMORY.md](C:/Users/Administrator/.codex/memories/MEMORY.md) for `safe.directory`, `study-rag`, and `SSH remote`.

Procedure:
1. Verify the user wants execution, not just an explanation.
2. Inspect the repo's current branch, status, and remotes before changing anything.
3. If an SSH remote is already configured, use that path directly instead of stalling on approval assumptions. [ad-hoc note]
4. If Git reports `detected dubious ownership`, run:
   `git config --global --add safe.directory <repo-path>`
5. Retry the blocked Git command after the safe-directory fix.
6. Confirm the push/submit step completes and that the repo status is clean enough for the user's request.

Efficiency plan:
1. Check remotes and the exact Git error first; do not speculate.
2. Reuse the existing SSH remote rather than discussing alternate transports when SSH is already configured. [ad-hoc note]
3. Stop once the blocked Git command succeeds or once the repo state shows the issue is not `safe.directory` related.

Pitfalls and fixes:
- `detected dubious ownership`
  Likely cause: the repo owner context differs from the current Windows account.
  Fix: add the repo path to the global `safe.directory` list, then retry.
- Push/submit stalls because the agent assumes network approval is required
  Likely cause: the existing SSH remote was not checked first.
  Fix: verify the remote and continue with that SSH path when it is already configured. [ad-hoc note]

Verification checklist:
1. Target repo path is correct.
2. The repo already had an SSH remote before changes were made.
3. Any `safe.directory` error is gone after the fix.
4. The originally blocked Git step now succeeds, or the remaining blocker is clearly different.
