---
name: unclaim-ticket
description: Release a Plane issue or Trello card claimed by an agent session. Use when unclaiming a ticket, releasing ownership, or handing back work.
---

# Unclaim ticket

Release a claim created by the `claim-ticket` skill by adding a comment. Keep the claim comment and all other ticket history intact. Releasing a claim does not change the ticket's state or list, including when it is Done.

1. Identify the Plane issue or Trello card from the user's context, URL, or ID. If ambiguous, ask the user to identify it.
2. Obtain the current session ID from trusted session context or a runtime-provided identifier, and the actual hostname of the machine running the session (for example, `hostname`). Do not guess or substitute process IDs, terminal sessions, or remote hosts. If either is unavailable, ask the user before changing the ticket.
3. Read the ticket and all comments, following pagination. Interpret claim and unclaim comments in chronological order: an unclaim releases an earlier active claim with the same host and session ID, and a later claim is active again. Identify the active claim belonging to this host and session. Do not release someone else's claim without explicit user authorization identifying the claim.
4. If there is no active matching claim, do not add a duplicate release. Report the result. Legacy `Claimed by session: <session-id>` comments have no host and cannot be matched safely by session ID alone. If a legacy claim may be the intended one, ask the user to identify and authorize its release. Likewise, ask when the claim or its owner is ambiguous.
5. Add a new comment for the identified claim:

   `Unclaimed by host: <hostname>; session: <session-id>`

   Use the host and session from the claim being released, including when the user explicitly authorizes release of another owner's claim. For an authorized legacy claim, instead use `Unclaimed legacy claim by session: <session-id>` so the release explicitly identifies that session-only claim. Never delete or edit the claim comment.
6. Re-read the comments to verify the release was recorded, and report the ticket and released claim. If the comment fails or cannot be verified, report that rather than claiming success. Comments are not an atomic lock; report any concurrent or ambiguous claims for the user to resolve.

For Plane, discover the connected Plane MCP tools and current schemas, including through MCPHub when available. Use `plane-workitem` to identify and read the issue and `plane-workitem_comment` to list and create comments; escape inserted values as HTML for `comment_html`. For Trello, load the `trello` skill and use its card and comment operations or equivalent connected tools. If the service or credentials are unavailable, explain what is missing and stop.
