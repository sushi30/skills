---
name: report
description: Report a child session's findings, implementation outcome, or blocker to its parent session. Trigger on report, findings, parent when the request matches this workflow.
---
# Report

## 1. Identify recipient and scope

Find the parent session and original brief. Check what decision the parent needs to make, the requested output and any constraints on disclosure. If no parent or messaging mechanism is available, prepare the report locally and say delivery is unavailable.

## 2. Gather evidence

Review the work performed, relevant paths or links, changes, tests and results. For an investigation, separate observed facts from hypotheses and note failed or unavailable checks. For implementation, identify the branch or commit and any uncommitted changes. Do not expose secrets.

## 3. Compose the report

Lead with the conclusion or blocker. Include concise evidence with paths or links, changes made, checks and outcomes, uncertainty or risks, and a concrete recommended next step. State when work is incomplete rather than implying success. Give enough context for the parent to act without replaying the investigation.

## 4. Deliver and finish

Send the report through the harness's parent-agent messaging mechanism, if available. Confirm delivery from the tool result; never claim it was sent when it failed. Finish the child session with the same essential outcome and any delivery failure.
