---
name: drawio-sequence-diagram
description: Create and revise editable UML sequence diagrams in Draw.io through an available Draw.io MCP server. Use for service interactions, API request flows, actors, lifelines, messages, asynchronous events, alternate paths, retries, and error handling that must be delivered as a .drawio file.
---

# Draw.io Sequence Diagram

Create an editable UML sequence diagram; do not replace it with Mermaid, a screenshot, or a prose-only flow when a Draw.io artifact is requested.

## Workflow

1. Identify the initiating actor, participating systems, message order, return values, and exceptional or conditional paths. Ask only about ambiguity that changes the flow materially.
2. Inspect the available MCP tools and use the Draw.io tool/server to create or update the requested `.drawio` file. Do not assume a particular tool name.
3. Arrange lifelines left-to-right in interaction order. Use one concise verb phrase per message and number messages only when it improves review.
4. Use solid arrows for synchronous calls, open arrows for asynchronous messages, and dashed arrows for explicit returns. Use activation bars only while a participant executes work.
5. Use UML combined fragments for control flow: `alt` for mutually exclusive outcomes, `opt` for optional work, and `loop` for retries or repetition. Label each guard condition.
6. Keep happy path at the top and errors/retries below it. Validate each return and branch against its initiating call, then save the editable `.drawio` artifact and report its path.

## Conventions

- Show external actors, client/UI, gateway, services, data stores, and third parties as separate lifelines when they are distinct responsibilities.
- Do not make a database call look like a user-facing API call; name operations at the correct abstraction level.
- Include failures that affect the requested behaviour. Do not add speculative infrastructure calls.
- If the request is a business process rather than message exchange, recommend an activity or flowchart instead of forcing a sequence diagram.

## Example request

"Draw the checkout flow: customer submits cart, API authorizes payment, inventory is reserved, order is persisted, then a confirmation event is sent. Show payment decline and reservation failure."

