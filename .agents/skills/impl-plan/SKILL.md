---
name: impl-plan
description: Translate a design into scoped implementation tasks, record dependencies and acceptance criteria, and track progress in impl-plans.
allowed-tools: Read, Write, Glob, Grep
---

# Implementation plans

Read the relevant design section, existing plans and affected interfaces. Use [the repository template](../../../impl-plans/templates/plan-template.md). Extend the current plan when its scope fits. Store new plans in `impl-plans/active/` and maintain the index in `impl-plans/README.md`.

- Link the design section and state the intended behavior and exclusions. Identify deliverable paths, contracts, signatures and compatibility constraints. Leave implementation code to the implementer.
- Give each task a status, dependencies, parallelizability and observable completion criteria. A task should fit one session. Parallel tasks need independent files, state and dependencies.
- Keep a plan within 400 lines, eight modules and ten tasks. Split larger work by deliverable and cross-link related plans. A small change can be one task.
- Record behavior, edge cases and evidence needed for acceptance. Defer routine verification to the repository workflow. Include additional checks only for a concrete requirement.
- Update status, checkboxes and a dated progress log each session. Record blockers and decisions. Mark complete only after verifying the criteria. Move completed plans to `impl-plans/completed/` and update links and the index.
