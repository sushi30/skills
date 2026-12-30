---
name: unclaim-ticket
description: Release a Plane issue or Trello card claimed by an agent session. Use when unclaiming a ticket or releasing ownership.
---

# Unclaim ticket

1. Load and follow the `claiming-ticket` skill for identity, ownership, comment formats, conflicts, and service access.
2. Identify the ticket from context, URL, or ID; ask if ambiguous. Read the ticket and all comments and identify the active claim according to the shared skill. If no matching active claim exists, report it without adding a duplicate release. Ask when the intended claim or owner is ambiguous.
3. Add the appropriate release comment defined in `claiming-ticket`, using the identity of the claim being released. Preserve the claim comment and ticket status.
4. Re-read comments to verify the release. Report the ticket and released claim; if the comment fails or cannot be verified, report that instead. Report any concurrent or ambiguous claims for the user to resolve.
