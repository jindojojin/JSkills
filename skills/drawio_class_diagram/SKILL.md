---
name: drawio-class-diagram
description: Create and revise editable UML class diagrams in Draw.io through an available Draw.io MCP server, following the bundled class-diagram template. Use for object-oriented domain models, classes, interfaces, attributes, operations, inheritance, composition, aggregation, dependencies, and multiplicities that must be delivered as a .drawio file.
---

# Draw.io Class Diagram

Create an editable UML class diagram; do not substitute a Mermaid diagram, image, or prose when a Draw.io artifact is requested.

## Workflow

1. Identify domain classes, value objects, interfaces, important attributes, operations, and relationship semantics. Preserve names and types supplied by the user.
2. Inspect the available MCP tools and use the Draw.io tool/server to create or update the requested `.drawio` file. Do not assume a particular tool name. When updating an existing diagram, retain the positions, sizes, and connector attachments of existing classes unless a requested change or a correctness issue requires moving them.
3. Start from `references/class-diagram-template.drawio`: copy it to the requested output path and leave the bundled template unchanged. Preserve its swimlane class layout, UML connectors, notes, and spacing conventions.
4. Build each normal class with the template's `swimlane`/`stackLayout` structure: class name header, attribute items, a separator, then operation items. Each field and each operation must be its own child cell; never combine multiple fields or methods with line breaks in one cell. Use the template's stereotype header for interfaces and abstract classes. Size each class to exactly its visible header and items; set its width for the longest visible header, attribute, or operation so text is neither clipped nor unnecessarily wrapped. Do not leave trailing empty space. Omit trivial getters/setters and implementation noise unless requested; use `...` only for unimportant omitted members.
5. Use the template's UML connectors: hollow triangle for inheritance/realization, filled diamond for composition, hollow diamond for aggregation, solid line for association, and dashed arrow for dependency. Add role names and multiplicities where relevant. Anchor each connector with `source` and `target` set to a complete class or member item; do not attach to partial text, use fixed source/target points, absolute waypoints, or explicit entry/exit coordinates. Let Draw.io recalculate connector endpoints when shapes move.
6. Use a note with a dashed connector only for material explanation that cannot fit in a class. Group cohesive classes into packages or bounded contexts, place base types and interfaces above implementations, and route connectors through open space. Connectors may cross one another but must never pass through a class shape.
7. Validate that every relationship has the correct UML marker, source/target attachment, and multiplicity where needed; each relationship appears exactly once; no connector crosses a class shape or uses fixed points; interfaces and abstract classes are not shown as instantiable; and no class has unused trailing space. Save the editable `.drawio` artifact and report its path.

## Conventions

- Use `+`, `-`, `#`, and `~` for public, private, protected, and package visibility when visibility is known; otherwise omit it.
- Use `attribute: Type` and `operation(param: Type): ReturnType` notation.
- Use composition only when the part cannot meaningfully outlive its whole; otherwise use association or aggregation.
- Keep persistence framework classes, controllers, and DTOs out of a domain model unless the request asks for implementation structure.
- Follow `references/class-diagram-template.drawio` rather than recreating its shapes or connector styles from scratch.

## Example request

"Create a class diagram for a library: Library owns branches; a branch holds copies; books have authors; members borrow copies through loans. Include an `OverduePolicy` interface."
