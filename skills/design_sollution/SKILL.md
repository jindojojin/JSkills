---
name: design-sollution
description: "Design a complete FE and BE solution from a user problem and solution idea, and generate SOLLUTION_DESIGN.md with use cases, user flows, API calls, backend logic, and database touchpoints. Use for turning requirements into a detailed implementation design that can feed API documentation and task generation."
argument-hint: design_sollution
---

# Solution Design

Create a reusable workflow for turning a user problem and proposed idea into a detailed implementation design.

## When to Use
- The user asks for a solution design document.
- The user provides a problem statement, feature idea, or draft solution and wants a fuller implementation plan.
- The user needs one document that is detailed enough to drive API documentation and task generation.
- The user wants FE and BE responsibilities, use cases, and data flow explained together.

## Inputs to Read
- The user problem or business need.
- Any proposed solution idea or constraints already provided.
- Existing product requirements, URD, Dev Analyze notes, API documentation, or screen references.
- Existing database or domain context if available.

## Workflow
1. Restate the problem in implementation terms and identify the core feature goals.
2. Extract the main use cases implied by the solution idea and the user need.
3. For each use case, define the user-visible flow first: which screen, tab, or dialog the user uses, what they do there, and what outcome they expect.
4. Map each user action to FE behavior, including validation, state updates, conditional UI, and API invocation points.
5. Map each FE action to BE responsibilities, including endpoint needs, orchestration, validation, business rules, and shared logic modules.
6. Identify the data the BE must read or write and name the database, collection, or table involved.
7. Capture inputs and outputs for each important BE function so the design can later become task-sized implementation work.
8. Highlight dependencies, edge cases, error states, and any ordering constraints between FE, API, and data persistence.
9. Write the final result to `SOLLUTION_DESIGN.md`.

## Design Questions to Answer
For each use case, make sure the document answers these questions:
- Which screen, tab, or dialog does the user interact with?
- What exact interaction happens there?
- Which API does the FE call?
- What input does the BE receive, and what output does it return?
- What business logic or helper function does the BE need?
- What database, table, collection, or entity is read or written?
- What validation, permission, or state transition rules matter?

## Document Structure
`SOLLUTION_DESIGN.md` should usually include:
- Problem summary.
- Assumptions and constraints.
- Use case list.
- Per-use-case flow description.
- FE behavior and interaction details.
- BE endpoint and logic details.
- Data model and database touchpoints.
- Error cases, edge cases, and non-functional constraints when relevant.
- Open questions or unresolved dependencies.

## Writing Rules
- Keep the design concrete enough that another skill can turn it into API docs and tasks.
- Prefer feature and user-flow language over file or class names.
- Separate FE, API, BE logic, and database responsibilities clearly.
- If multiple use cases share the same endpoint or helper function, describe the shared piece once and reference it from the relevant flows.
- If information is missing, make the smallest reasonable assumption and list it clearly as an assumption.

## Completion Checks
- Every major use case from the problem statement is covered.
- Each use case explains the user flow, FE actions, API calls, BE logic, and data access path.
- The document names the likely screens, tabs, or dialogs involved.
- The document is detailed enough to serve as input for API documentation and task generation.
- The final file is named `SOLLUTION_DESIGN.md` unless the user asks for a different path.
