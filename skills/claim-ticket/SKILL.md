---
name: claim-ticket
description: Claim a Plane issue or Trello card for the current agent session. Use when starting work on a ticket or coordinating ownership.
---

# Claim ticket

1. Load and follow the `claiming-ticket` skill for identity, ownership, comment formats, conflicts, and service access.
2. Identify the ticket from context, URL, or ID; ask if ambiguous. Read its status and all comments and resolve ownership according to the shared skill. If this host and session already have an active claim, reuse it; stop on any other active or ambiguous claim.
3. Find the actual in-progress state or list. For Plane, discover `plane-state` and list the project's states, preferring the state named In Progress; the `started` group can contain multiple states. Ask if the destination is missing or ambiguous. Move the ticket there using `plane-workitem` update with the selected state UUID, or the equivalent Trello move operation, leaving unrelated fields unchanged. If the move fails, stop and report it.
4. Unless the current identity already has an active claim, add the claim comment defined in `claiming-ticket`. If adding it fails, report that the ticket moved but the claim was not recorded.
5. Re-read the ticket and comments. If another active or ambiguous claim exists, report the conflict and stop work until the user resolves it. Otherwise report the ticket, state, host, and session ID.
