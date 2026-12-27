---
name: claim-ticket
description: Claim a Plane issue or Trello card for the current agent session by moving it to in progress and commenting with the session ID. Use when starting work on a ticket or coordinating ticket ownership between sessions.
---

# Claim ticket

Claim a specific ticket for the current session so other sessions can see who is working on it. The session ID is the claim identity; do not assume a human or agent identity, assign the ticket, or invent an ID.

## Before changing the ticket

1. Identify the Plane issue or Trello card from the user's context, URL, or ID. If the ticket or service is ambiguous, ask the user to identify it.
2. Obtain the current agent session ID from trusted session context or a runtime-provided session identifier. Do not use a process ID, terminal or tmux session, a guessed ID, or another session's ID. If it is unavailable, ask the user for the current session ID before making changes.
3. Read the ticket, its current status, and its comments. Find the project's or board's actual in-progress state or list. If the destination is missing or ambiguous, ask the user; do not create or guess one.
4. Look for an existing claim comment in the format below. A claim from a different session is a conflict unless the conversation or subsequent ticket comments clearly establish that it was released or superseded. Report the conflict and stop; do not overwrite it or assume it is stale. If the same session already claimed the ticket, reuse that claim instead of posting a duplicate.

## Claim

For Plane, use the connected Plane MCP server, including through MCPHub when available. Discover the tools and their current schemas before calling them:

- Use `plane-workitem` with `retrieve_by_identifier` for a project issue identifier, or `retrieve` with project and work item IDs. Use `search` if needed to identify the issue.
- Use `plane-state` with `list` and the issue's project ID to find the in-progress state. Prefer the actual state named In Progress; the `started` group can contain multiple states.
- Use `plane-workitem_comment` with `list` to inspect comments, and `create` with `comment_html` to add the claim. Follow pagination to inspect all relevant comments and states. Escape the session ID as HTML when building the comment.
- Use `plane-workitem` with `update`, passing the project ID, work item ID, and selected state UUID in `state`; leave unrelated fields unchanged.

For Trello, load the `trello` skill and use its card, lists, move-card, and add-comment operations, or equivalent connected Trello tools. If the required service or credentials are unavailable, explain what is missing and stop.

1. Move the ticket to the identified in-progress state or list, unless it is already there. If the move fails, stop and report the failure.
2. Add this comment, substituting the actual current session ID:

   `Claimed by session: <session-id>`

   If the same session already has a claim comment, skip adding another. If adding the comment fails, report that the ticket was moved but the claim was not recorded; do not report success.
3. Re-read the ticket and comments. If another session has also claimed it, report the conflict and stop work on the ticket until the user resolves it. Otherwise report the ticket, its in-progress state, and the session ID.

Comments and status changes are not an atomic lock. Simultaneous claims can race, including after the final check; do not promise exclusive ownership. If the service provides an atomic claim or locking operation, use it when available and still record the session ID in a comment.

## Mention the ticket in a pull request

When a pull request is intended to close or resolve the claimed Plane ticket, mention the ticket's identifier and URL in the PR description, for example:

`Closes Plane issue PROJ-123: https://plane.example.com/...`

Use a closing keyword only when the repository's GitHub–Plane integration supports it; otherwise link the issue explicitly without claiming it will close automatically. Do not rely on the branch name or commit messages alone. If the PR already exists and omits the ticket, update the PR description.

## Capture knowledge that affects other work

While working on a claimed ticket and before handing it back, consider whether discoveries or decisions have lasting implications for other tickets or the wider design. Examples include shared constraints, changed assumptions, and architectural decisions. Do not add routine progress, commit references, or decisions specific to this implementation merely to record activity.

When such knowledge needs to be preserved, use the project's established knowledge base or other appropriate source of truth if its location and the intended change are clear. If the destination, scope, or need for persistence is unclear, ask the user what should be recorded and where. Do not invent a storage location or present an unconfirmed proposal as an accepted decision.

Add a concise ticket comment describing the cross-ticket implication and linking to the persisted knowledge when available. If persistence is pending or unavailable, say so in the comment and report the gap to the user. Reuse or update an existing relevant comment where supported to avoid duplicates; if there is no material knowledge to share, add no comment.
