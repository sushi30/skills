---
name: catch-up
description: Reconstruct an existing thread's context, compare it with current repository and PR state, and determine whether work remains useful. Trigger on catch up, resume, sync when the request matches this workflow.
---
# Catch up

Read the thread and its linked artifacts, user decisions, unfinished work, repository status and any PR or issue. Fetch or otherwise inspect the latest default branch and live review/CI state where available. Compare the original goal and implementation to current behavior and changes, not just merge conflicts. Preserve uncommitted work and distinguish evidence from uncertainty.

If evidence clearly shows the work is merged, superseded or no longer needed, settle the thread using the harness's thread organizer when available; preserve user changes and report the evidence and any cleanup blockers. Do not close shared issues, post messages, or discard work without authorization. If it is still needed or unclear, leave the thread active and give a concise summary of the goal, current state, remaining work and recommended next step. Do not start implementation merely because you caught up.
