---
name: handoff
description: Hand work to a new independent session, or delegate to a monitored child when explicitly requested. Trigger on handoff, delegate, handover when the request matches this workflow.
---
# Handoff

## 1. Establish the task and starting point

Identify the requested outcome, scope, constraints, relevant files, acceptance criteria and checks. Inspect the repository with `git status --short --branch` and `git rev-parse HEAD`. Note uncommitted changes and commits the child needs; do not assume a fresh checkout contains either. Never include credentials in a brief.

## 2. Choose workspace and mode

- **Implementation:** use a separate worktree based on the parent revision that contains the required committed work. If the task depends on uncommitted changes, make them available through an authorized, reviewable mechanism before launching; do not silently omit them. Use the harness's worktree isolation mechanism when it provides one.
- **Investigation:** use the parent's existing worktree, so the child sees the same state. Describe it as read-only unless edits are requested.
- **Independent handover (default):** a handoff starts a new independent session. In T3 Code, use `t3_thread_launch` (or `create_threads` for multiple sessions), with `workspaceStrategy` when a separate worktree is needed. Give it a complete brief and return its link; do not monitor it unless asked.
- **Delegation:** when the user explicitly asks for a child or monitored delegation, use a child agent. Decide whether the parent will wait or do independent work, and use the harness's completion or wait mechanism. Do not poll when the harness provides notification.

Honor an explicitly requested base or mode. If the harness cannot supply the needed workspace or session type, explain the limitation and do not claim isolation.

## 3. Brief and launch

Send the outcome, repository and exact base, relevant context and paths, workspace choice, constraints, acceptance criteria, verification commands, and expected deliverable. For delegation, specify what the child should report and how the parent receives completion. Give a clear boundary for changes and avoid unrelated context. Launch with the harness's appropriate agent/session tool, not a shell-created substitute for a managed worktree.

## 4. Follow through

For monitored work, receive the result, inspect its evidence and changes, integrate or act on it as authorized, and report blockers. For an independent handover, provide the link and state that it is not being monitored. If launch or delivery fails, say so and retain the brief for retry.
