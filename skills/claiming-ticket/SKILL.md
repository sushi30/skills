---
name: claiming-ticket
description: Understand ticket ownership, claim comments, and release history for Plane issues and Trello cards. Use when coordinating ownership, interpreting claims, or releasing tickets.
---

# Claiming ticket knowledge

Ticket ownership is recorded in comments. A host and current agent session ID together identify a claim; do not assume a human or agent identity or assign the ticket. Obtain the session ID from trusted session context or a runtime-provided identifier, never from a process ID, terminal or tmux session, a guess, or another session. Obtain the hostname of the machine running the session (for example with `hostname`), consistently; do not infer it from a remote service. Ask the user if either is unavailable.

Read the ticket and all comments, following pagination, in chronological order. The comment formats are:

- Claim: `Claimed by host: <hostname>; session: <session-id>`
- Release: `Unclaimed by host: <hostname>; session: <session-id>`
- Authorized release of a legacy claim: `Unclaimed legacy claim by session: <session-id>`

A matching release applies only to an earlier active claim with the same host and session; a later claim is active again. Legacy `Claimed by session: <session-id>` comments have no host. Treat them as active until a subsequent explicit release or supersession identifies them; never infer ownership from a matching session ID alone. Ask the user to identify and authorize release of an ambiguous legacy claim. An active claim belonging to someone else, or an ambiguous claim, is a conflict when claiming: report it and stop. Never release someone else's claim without explicit user authorization identifying it. Preserve all claim comments and ticket history. A release does not change the ticket state or list.

Comments and status changes are not an atomic lock. Simultaneous claims can race even after verification; do not promise exclusive ownership. Use an atomic claim or locking operation if available, and still record the claim comment.

For Plane, discover the connected Plane MCP tools and current schemas, including through MCPHub when available. Use `plane-workitem` to identify and read the issue and `plane-workitem_comment` to list and create comments; escape inserted values as HTML for `comment_html`. For Trello, load the `trello` skill and use its card and comment operations or equivalent connected tools. If the service or credentials are unavailable, explain what is missing and stop.

## Claim flow

1. Identify the ticket from context, URL, or ID; ask if ambiguous. Read its status and all comments and resolve ownership according to the shared skill. If this host and session already have an active claim, reuse it; stop on any other active or ambiguous claim.
2. Find the actual in-progress state or list. For Plane, discover `plane-state` and list the project's states, preferring the state named In Progress; the `started` group can contain multiple states. Ask if the destination is missing or ambiguous. Move the ticket there using `plane-workitem` update with the selected state UUID, or the equivalent Trello move operation, leaving unrelated fields unchanged. If the move fails, stop and report it.
3. Unless the current identity already has an active claim, add the claim comment defined in `claiming-ticket`. If adding it fails, report that the ticket moved but the claim was not recorded.
4. Re-read the ticket and comments. If another active or ambiguous claim exists, report the conflict and stop work until the user resolves it. Otherwise report the ticket, state, host, and session ID.

## Unclaim flow

1. Identify the ticket from context, URL, or ID; ask if ambiguous. Read the ticket and all comments and identify the active claim according to the shared skill. If no matching active claim exists, report it without adding a duplicate release. Ask when the intended claim or owner is ambiguous.
2. Add the appropriate release comment defined in `claiming-ticket`, using the identity of the claim being released. Preserve the claim comment and ticket status.
3. Re-read comments to verify the release. Report the ticket and released claim; if the comment fails or cannot be verified, report that instead. Report any concurrent or ambiguous claims for the user to resolve.

## Mention the ticket in a pull request

When a pull request is intended to close or resolve the claimed Plane ticket, mention the ticket's identifier and URL in the PR description, for example:

`Closes Plane issue PROJ-123: https://plane.example.com/...`

Use a closing keyword only when the repository's GitHub–Plane integration supports it; otherwise link the issue explicitly without claiming it will close automatically. Do not rely on the branch name or commit messages alone. If the PR already exists and omits the ticket, update the PR description.

## Capture knowledge that affects other work

While working on a claimed ticket and before handing it back, consider whether discoveries or decisions have lasting implications for other tickets or the wider design. Examples include shared constraints, changed assumptions, and architectural decisions. Do not add routine progress, commit references, or decisions specific to this implementation merely to record activity.

When such knowledge needs to be preserved, use the project's established knowledge base or other appropriate source of truth if its location and the intended change are clear. If the destination, scope, or need for persistence is unclear, ask the user what should be recorded and where. Do not invent a storage location or present an unconfirmed proposal as an accepted decision.

Add a concise ticket comment describing the cross-ticket implication and linking to the persisted knowledge when available. If persistence is pending or unavailable, say so in the comment and report the gap to the user. Reuse or update an existing relevant comment where supported to avoid duplicates; if there is no material knowledge to share, add no comment.
