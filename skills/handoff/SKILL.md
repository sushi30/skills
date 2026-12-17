---
name: handoff
description: Hand work to another agent session, either as monitored delegation or an independent handover. Trigger on handoff, delegate, handover when the request matches this workflow.
---
# Handoff

Identify the outcome, relevant context, constraints, repository and starting revision. Include acceptance criteria and verification steps; avoid sending secrets. Classify the task: implementation uses a separate worktree based on the appropriate parent revision, including required unpublished work; investigation uses the parent's worktree. If the harness cannot supply the needed isolation, explain the limitation instead of pretending it did.

Default to a monitored delegation when the parent needs the result. Specify how to receive completion, what to report, and whether the parent is waiting or continuing independent work. Use the harness's child-agent and wait mechanisms; do not poll or create a separate top-level thread as a substitute. When the user requests a handover to run independently, create a separate session using the harness's thread tools, provide a self-contained brief and link, and do not monitor it unless asked. Preserve any user-specified base or mode.
