---
name: drawio-flow-diagram
description: Create and revise editable flow diagrams in Draw.io through an available Draw.io MCP server, following the bundled flowchart template. Use for business processes, user journeys, operational workflows, algorithms, decision logic, approvals, and exception paths that must be delivered as a .drawio file.
---

# Draw.io Flow Diagram

Create an editable Draw.io flow diagram; do not substitute Mermaid, an image, or prose when a diagram artifact is requested.

## Workflow

1. Identify the trigger, ordered actions, decisions, outcomes, owners, inputs and outputs, and material exception paths. Ask only about ambiguity that changes the flow materially.
2. Inspect the available MCP tools and use the Draw.io tool/server to create or update the requested `.drawio` file. Do not assume a particular tool name. When updating an existing diagram, retain the positions, sizes, and connector attachments of existing shapes unless a requested change or correctness issue requires moving them.
3. Start from `references/flow-diagram-template.drawio`: copy it to the requested output path and leave the bundled template unchanged. Preserve its flowchart shapes, connector styles, note style, and spacing conventions.
4. Use a terminator for each start or end, a process rectangle for an action, a diamond for a decision, a parallelogram for material input or output, and a document shape only when the step produces or consumes a document. Write concise action labels using a verb phrase. Do not use a decision diamond for a normal action.
5. Lay out the primary flow top-to-bottom. Place decision branches to the left and right, label every outgoing decision connector with a concise guard such as `Yes` and `No`, and rejoin branches only after their outcomes converge. Leave a clear routing corridor between columns and at least one grid cell between non-connected shapes. Use solid block-headed arrows for control flow. Anchor connectors to complete shapes; do not use fixed source or target points or explicit entry/exit coordinates.
6. Use swimlanes only when responsibilities materially affect the flow. Put each step in its owner's lane and keep handoffs between lanes explicit. Keep normal completion near the bottom, route errors or rework to the side or below the happy path, and use a loop only when the flow can repeat.
7. Use a note with a dashed connector only for material context that cannot fit in a step. Minimize connector crossings and keep arrows flowing in one direction where practical. First move or resize shapes to create an open route. If Draw.io still routes a connector over a non-endpoint shape, add only the minimum orthogonal intermediate waypoints needed to route around that shape; keep its source and target dynamically attached. Never allow a connector to pass through a shape, run across its label, or enter its interior except at the source or target boundary.
8. Inspect the rendered diagram after creating or updating it, not only the XML. Validate that every path starts at a trigger and ends at a terminator, each decision has labeled outgoing branches, all branches either terminate or rejoin deliberately, every connector is dynamically attached to complete shapes, and every connector has an unobstructed route that does not cross a non-endpoint shape or label. Move shapes or reroute connectors until these checks pass. Save the editable `.drawio` artifact and report its path.

## Conventions

- Use one diagram for one coherent process. Split unrelated processes rather than combining them into a large, ambiguous flow.
- Show a user, system, team, or external party as a labeled swimlane or distinct step only when its responsibility matters to the requested flow.
- Include failures, rejection, and retry paths that change the outcome. Do not add speculative implementation steps.
- Use a sequence diagram for interactions between participants over time, and an activity or flow diagram for control flow within a process.
- Follow `references/flow-diagram-template.drawio` rather than recreating its shapes or connector styles from scratch.

## Example Request

"Create a flow diagram for an expense approval: employee submits a claim, manager reviews it, finance checks the receipt, approved claims are paid, and rejected claims return to the employee with a reason."
