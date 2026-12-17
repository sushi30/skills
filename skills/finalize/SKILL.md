---
name: finalize
description: Prepare work for review in a pull or merge request and monitor its checks until ready. Trigger on finalize, deliver, PR when the request matches this workflow.
---
# Finalize

Review the work against the request, inspect the diff and working tree, and protect unrelated changes. Run appropriate checks, fix issues, and describe meaningful limitations. Prepare a focused commit and a reviewable PR/MR against the right base; include the problem, solution and validation. Respect repository instructions and existing authorization. Do not merge unless explicitly requested.

After pushing, use the harness's PR linking and monitoring facilities if available. Check the current head, CI and review status. Fix actionable failures, rerun relevant checks, push updates, and keep monitoring the current head until required CI passes or an external blocker needs the developer. Avoid polling loops where a watcher exists. Return the PR link, head, CI and review state and any blocker. Do not claim success for pending, failed, skipped or unavailable checks; stop watching when the harness requires it.
