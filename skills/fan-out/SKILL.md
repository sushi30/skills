---
name: fan-out
description: Split work into parallel sessions or sub-agents, planning the split before launching it. Trigger on fan out, spin up sessions, in parallel when the request matches this workflow.
---
# Fan out

Match the amount of planning to the size of the work. For two obvious tasks, a two-line plan is enough.

## 1. Plan the split

List the pieces. For each give the outcome, the deliverable (answer, ticket, PR) and where it runs:

- **Sub-agent:** this session needs the result to continue, and the piece is short or read-only, such as search, research, review or comparing options.
- **Top-level session:** the piece stands alone, delivers its own PR or ticket, runs long, or the user will want to steer it.

Check for overlap: the same files, the same live environment, or one piece needing another's result. Merge those pieces, order them, or say what will conflict. Keep in this session anything that needs the user's hands or decisions.

Show the plan briefly, with any model choice and each stopping point (for example, a PR with passing CI and no merge). Ask only about what is unclear. If the user already named the pieces and where they run, launch without asking and mention any overlap.

## 2. Launch

Brief each piece using the `handoff` skill. Each brief stands alone and names what its siblings cover, so it stays out of their scope. Give code changes separate worktrees. Honor the requested destination and model.

Report a link and one line per piece. A launch is not a result: say what is still unconfirmed, and retry or report failed launches.

## 3. Gather

How results come back depends on where each piece ran. A fan-out with both kinds follows both.

**Sub-agents:** this session owns the result. Wait for them, check their evidence, resolve disagreements, and deliver one combined answer.

**Top-level sessions:** each session owns its result. Do not wait for or monitor them unless asked. When asked for status, read each one and report its state, PR and what it needs from the user, plus any conflicts and merge order.

Work found later can join the fan-out; check it for overlap first.
