---
name: drawio-sequence-diagram
description: Create and revise editable UML sequence diagrams in Draw.io through an available Draw.io MCP server, following the bundled sequence-diagram template. Use for service interactions, API request flows, actors, lifelines, messages, asynchronous events, alternate paths, retries, and error handling that must be delivered as a .drawio file.
---

# Draw.io Sequence Diagram

Create an editable UML sequence diagram; do not replace it with Mermaid, a screenshot, or a prose-only flow when a Draw.io artifact is requested.

## Workflow

1. Identify the initiating actor, participating systems, message order, return values, and exceptional or conditional paths. Ask only about ambiguity that changes the flow materially.
2. Inspect the available MCP tools and use the Draw.io tool/server to create or update the requested `.drawio` file. Do not assume a particular tool name. When updating an existing diagram, retain the positions, sizes, lifelines, activation blocks, and connector attachments unless a requested change or correctness issue requires moving them.
3. Start from `references/sequence-diagram-template.drawio`: copy it to the requested output path and leave the bundled template unchanged. Preserve its `umlLifeline` participants, child activation blocks, UML frames, guards, notes, and connector styles.
4. Arrange lifelines left-to-right in interaction order. Use one concise verb phrase per message and number messages only when it improves review. Place messages strictly top-to-bottom in chronological order: message `n + 1` must be lower than message `n`, and a return must be lower than its dispatch. Put activation blocks inside their owning lifeline and size them to the participant's execution interval.
5. Use solid block-headed arrows for synchronous dispatches and dashed open-headed arrows for explicit returns. Anchor every internal arrow with `source` and `target` set to complete activation blocks, not a specific connection point on an activation bar. Do not attach several chronologically distinct messages to the same long activation block: create or split activation blocks so each message has source and target blocks at its own timeline position. A dispatch must be vertically above its matching return. Do not use fixed source/target points, absolute waypoints, or explicit entry/exit coordinates for normal calls: attached arrows must recalculate when lifelines move. Use the template's self-call structure for re-entrant work: connect the outer activation to its nested activation block with the template's orthogonal route, never to the lifetime line.
6. Use the template's dashed `umlFrame` combined fragments for control flow: `alt` for mutually exclusive outcomes, `opt` for optional work, and `loop` for retries or repetition. Use guard text such as `[condition]` for each branch, and a dashed note only for material explanation.
7. Keep happy path at the top and errors/retries below it. Validate that every message is lower than its predecessor, each return and branch matches its initiating call, every dispatch is above its matching return, every normal arrow is dynamically attached to complete activation blocks at its own timeline position, self-call arrows follow the template and target a nested activation block rather than the lifetime line, no arrow crosses a participant header or activation block except at its endpoint, and frames/guards contain the paths they describe. Save the editable `.drawio` artifact and report its path.

## Conventions

- Show external actors, client/UI, gateway, services, data stores, and third parties as separate lifelines when they are distinct responsibilities.
- Do not make a database call look like a user-facing API call; name operations at the correct abstraction level.
- Include failures that affect the requested behaviour. Do not add speculative infrastructure calls.
- If the request is a business process rather than message exchange, recommend an activity or flowchart instead of forcing a sequence diagram.
- Follow `references/sequence-diagram-template.drawio` rather than recreating its shapes or connector styles from scratch.

## Example request

"Draw the checkout flow: customer submits cart, API authorizes payment, inventory is reserved, order is persisted, then a confirmation event is sent. Show payment decline and reservation failure."
