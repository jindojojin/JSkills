---
name: api-documentation
description: Create and revise editable API documentation in Markdown by analyzing a codebase's screens, functions, routes, and services. Use for generating or updating API_DOCUMENTATION.md with a grouped table of contents, per-API JSON examples, and detailed tables for enums and constrained fields.
---

# Draw.io API Documentation

Create a reusable, codebase-aware API documentation workflow. Do not produce a diagram, Mermaid, or prose-only summary when the request is to generate API documentation.

## Workflow

1. Inspect the repository to identify the screens, user-facing functions, routes, handlers, controllers, request/response models, and the services that serve them directly or indirectly through UI-facing flows.
2. Group APIs by screen or feature area, not by file. When a feature spans multiple services, list every participating service in the documentation.
3. Create or update `API_DOCUMENTATION.md` with a top-level TOC section that includes a markdown table with these columns: `Method`, `Route`, `Service`, and `Purpose`.
4. For each API, add a dedicated subsection that explains the endpoint in the context of the screen or function it supports.
5. Include JSON examples for the main cases of each API. Cover the request and response for the common happy path first, then add the most important alternate or error cases when they materially change the contract.
6. For any enum, bounded numeric field, constrained string, optional flag, or other important validation rule, add a table that explains the allowed values, constraint meaning, and any behavioral impact.
7. Validate that every documented API appears in the TOC, the grouping is consistent, the service column names are accurate, the examples match the described contract, and the document is easy to scan.

## Conventions

- Prefer screen or feature labels that match how the product is described to users.
- If one endpoint supports multiple screens, document the shared endpoint once and reference all relevant screens in the surrounding text.
- If an endpoint is reused by multiple services or a gateway plus downstream service, show the service chain clearly in the `Service` column.
- Use concise, concrete language. Favor exact route paths, payload keys, and response fields over generic descriptions.
- Keep the TOC table compact and sorted in a way that follows the product flow or feature priority.

## Completion Checks

- The generated file is named `API_DOCUMENTATION.md` unless the user asked for a different target path.
- The TOC table covers all documented APIs and groups them by screen or function.
- Every API section includes request and response JSON examples for the main case, plus primary error examples when relevant.
- Every enum or constrained field that affects usage has a clear explanation table.
- The final document reflects the source code or API definitions instead of inferred behavior.

## Example Request

"Generate API_DOCUMENTATION.md for this app. Group endpoints by screen, show Method / Route / Service / Purpose in the TOC, and add JSON examples plus constraint tables for any enums or validation rules."