---
name: task-gen
description: "Generate TODO_TASK.md task breakdowns from API_DOCUMENTATION, URD, and Dev Analyze documents. Use for splitting one feature into small FE and BE tasks, consolidating API spec work per feature area, folding self-test coverage into each task, and estimating hours in a consistent way."
argument-hint: task_gen
---

# Task Generation

Create a reusable workflow for turning a feature analysis into a small, execution-ready task list.

## When to Use
- The user asks to generate `TODO_TASK.md`.
- The user wants a task breakdown from API documentation, URD, or Dev Analyze notes.
- The user wants FE and BE work split into smaller tasks with estimates.
- The user wants API spec work consolidated per feature area and self-test coverage folded into each task.

## Inputs to Read
- `API_DOCUMENTATION.md` or equivalent API spec notes.
- URD, requirement, or business-analysis documents.
- Dev Analyze documents, design notes, or implementation analysis.
- Any screen flow, route, or module notes that affect task size.

## Workflow
1. Collect the feature scope from the available documents and identify the main user journeys.
2. Group work by feature area first, then split into FE and BE tasks.
3. Split FE work by screen, tab, or dialog.
4. If a screen, tab, or dialog has complex state, validation, or interaction logic, create a separate FE logic task instead of merging it into a large UI task.
5. Split BE work by API.
6. If an API depends on difficult shared logic, create a separate module or service task for that logic.
7. Add API spec work as one consolidated task per feature area. In that task description, list every required API and what each API must do, instead of creating one task per API.
8. Treat self-test as an automatic part of every task. Append the relevant self-test coverage to the FE or BE task description instead of creating a separate self-test task section.
9. Estimate every task using the standard rules below and keep the task names short and specific.
10. Write the final result to `TODO_TASK.md`.

## Estimation Rules
| Task type | Default estimate |
|---|---:|
| FE screen, tab, or dialog | 3h |
| Simple BE API | 3h |
| Complex BE logic, shared module, or test-heavy task | 4h |
| Consolidated API spec task for one feature area | 0.5h per API included |

## Task Breakdown Rules
- Prefer many small tasks over one broad feature task.
- Keep each task name action-oriented and concise.
- Include enough description that a developer can start without rereading the full requirement.
- Use separate tasks for FE and BE, but keep API spec as one consolidated task per feature area and fold self-test into each task description.
- If multiple screens or APIs belong to one feature, keep them grouped under the same feature heading while still keeping the checklist limited to FE and BE task sections.
- If the source documents disagree, prefer the latest or most explicit requirement and note the assumption in the task description.

## Output Format
`TODO_TASK.md` should be easy to scan and should include:
- A feature grouping section.
- FE tasks grouped by screen, tab, or dialog.
- BE tasks grouped by API, with separate logic tasks when needed.
- API spec work represented as one consolidated task per feature area inside the BE section.
- Self-test coverage appended to each task description rather than shown as a separate task section.
- An estimate column or inline estimate in hours for every task.

## Completion Checks
- All major feature areas from the source documents are represented.
- FE tasks are split to the screen, tab, or dialog level.
- BE tasks are split to the API level, with separate logic tasks where complexity warrants it.
- API spec work is consolidated per feature area and includes all required APIs in the task description, with estimate calculated as 0.5h per API covered by that task.
- Self-test coverage is present in every task description rather than as separate tasks.
- Every task has a clear short name, description, and hour estimate.
- The final `TODO_TASK.md` is concise enough to use as an execution checklist.
