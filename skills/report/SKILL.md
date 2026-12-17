---
name: report
description: Report a child session's findings, implementation outcome, or blocker to its parent session. Trigger on report, findings, parent when the request matches this workflow.
---
# Report

Identify the parent and the original task. Synthesize the outcome for the parent's decision: conclusion, evidence with file paths or links, changes made, checks and results, remaining risks or uncertainty, and a concrete next step. For an investigation distinguish observed facts from hypotheses and note failed or unavailable checks. Keep it concise and avoid secrets. Send the report through the harness's parent-agent messaging mechanism, if available, then finish the child session. If no parent or messaging mechanism is available, provide the report in the session and state that delivery was unavailable. Never claim it was delivered without confirmation.
