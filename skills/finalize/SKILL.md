---
name: finalize
description: Prepare work for review in a pull or merge request and monitor its checks until ready. Trigger on finalize, deliver, PR when the request matches this workflow.
---
# Finalize

If the user requests finalization while implementation is in progress, treat it as a queued instruction: finish the authorized implementation and its checks, then carry out this workflow in the same session. Do not stop after the implementation or require the user to repeat the request.

## 1. Establish scope and review

Read the task and repository delivery instructions. Inspect `git status --short --branch`, `git diff`, `git diff --cached`, and the branch's changes against its target base. Identify unrelated or uncommitted user work and preserve it. Review the change for correctness, missing cases, secrets, and whether it meets the request; fix actionable issues.

## 2. Validate and prepare a commit

Run the repository's required checks and focused tests for the change. Diagnose and fix failures attributable to this work; record pre-existing or external blockers accurately. Stage only intended files, inspect `git diff --cached --check` and `git diff --cached`, then create a focused commit. Do not amend or rewrite another person's work without authorization.

## 3. Publish for review

Determine the target base and existing PR/MR before creating another. Fetch the base, for example `git fetch origin main` when `main` is the target, and check whether the branch is behind or conflicts. Update it using the repository's workflow while preserving user work; do not force-push without appropriate authorization. Push the branch, for example `git push -u origin <branch>`, and create or update the PR/MR. Describe the problem, resulting behavior and validation, with outstanding limitations. If the PR/MR closes or resolves a Plane ticket, mention the ticket's identifier and URL in the description; use a closing keyword only when the repository's integration supports it. If an existing PR/MR omits the ticket, update its description. Link the PR in the harness when supported. Do not merge unless explicitly requested.

## 4. Monitor and respond

Inspect the current PR head, required CI and review status. Use the harness's PR watcher when available, rather than a polling loop. For actionable failures, inspect logs, fix the underlying issue, rerun relevant local checks, push, and monitor the new head. Stop and report an external blocker or repeated failure that cannot be resolved. Do not treat pending, skipped, unavailable or failing checks as passing.

## 5. Hand back

When required CI passes, report the PR link, current head, checks, review state and any remaining caveats. If the harness requires a watcher to end the turn, register it after pushing and let it resume the thread on completion; follow its unwatch rules. If monitoring is unavailable, state that explicitly instead of promising a later update.
