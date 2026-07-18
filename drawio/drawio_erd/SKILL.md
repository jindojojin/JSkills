---
name: drawio-erd
description: Create and revise editable entity-relationship diagrams (ERDs) in Draw.io through an available Draw.io MCP server, following the bundled Entity Relation template. Use for database schema design, tables/entities, fields, primary and foreign keys, cardinalities, and schema documentation that must be delivered as a .drawio file.
---

# Draw.io ERD

Create an editable ERD; do not substitute a Mermaid diagram, an image, or prose when a Draw.io artifact is requested.

## Workflow

1. Extract entities, fields, keys, nullability, and relationship rules from the request. State only material assumptions that cannot be inferred.
2. Inspect the available MCP tools and use the Draw.io tool/server to create or update the requested `.drawio` file. Do not assume a particular tool name. When updating an existing diagram, retain the positions, sizes, and connector attachments of existing tables unless a requested change or a correctness issue requires moving them.
3. Start from `references/erd-template.drawio`: copy it to the requested output path and leave the bundled template unchanged. Preserve its entity-table layout, Entity Relation connectors, markers, notes, and spacing conventions.
4. Use a table for each entity: put the entity name in the header, put `PK` or `FK` in the left key cell, and put the field name in the right cell. Size each table to exactly its header plus its visible rows; do not leave an unused bottom row or empty space. Use the template's `...` row only for unimportant omitted fields. Include data types only when supplied or explicitly requested.
5. Connect the relevant PK row directly to its FK row with `entityRelationEdgeStyle` and the Entity Relation cardinality/optionality markers. Use marker pairs that express the stated relationship; do not imply a many-to-many relationship without a junction entity.
6. Use a note with a dashed connector only for material explanation that cannot fit in the entity table. Lay out parent entities above or left of dependants, minimize line crossings, and keep related entities near one another. Anchor every FK connector with `source` and `target` set to the complete PK/FK `tableRow` items. Do not attach to a partial key/name cell or set `entryX`/`entryY`/`exitX`/`exitY`: let Draw.io choose the attachment point on the item boundary and recalculate it when tables move. Do not use fixed source/target points or absolute waypoints. Connectors may cross one another but must never pass through an entity table.
7. Validate that every FK connector is anchored to an existing PK/candidate-key `tableRow`, every stated relationship appears exactly once, every connector has correct cardinality at both ends, no connector crosses an entity table, no connector uses fixed points or explicit entry/exit coordinates, and no entity table has a trailing blank row or unused space. Save the editable `.drawio` artifact and report its path.

## Conventions

- Use singular entity names unless the source schema names are fixed.
- Follow `references/erd-template.drawio` rather than recreating its shapes or connector styles from scratch.
- Distinguish conceptual relationships from physical FK columns when both are useful.
- Model associative entities explicitly, including their two FKs and any payload columns.
- Avoid inventing IDs, types, constraints, or cascade rules. Put unresolved choices in a small note on the diagram or in the response.

## Example request

"Create an ERD for users, orders, products, and order items. A user places many orders; an order contains one or more items; each item references one product."
