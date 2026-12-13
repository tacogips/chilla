---
name: rust-coding-standards
description: Write, refactor or review Rust in this repository. Apply its stable toolchain, API, ownership, error and module conventions.
allowed-tools: Read, Grep, Glob
---

# Rust coding standards

Start with the affected behavior, its callers and the nearest comparable implementation. Keep the patch coherent. Preserve public APIs, serialized data and observable behavior unless the task changes them. Include regression coverage for changed behavior.

## Toolchain and feedback

Use modern stable Rust through mise. Check the package edition and minimum Rust version in Cargo.toml and the toolchain pin in mise.toml. Prefer standard library support available across that range. Avoid nightly features and dependency or toolchain upgrades incidental to a fix.

Group related edits. Use existing native editor diagnostics or file parsing when helpful. Partial diagnostics cannot establish correctness. Follow AGENTS.md for final verification and cache handling.

## Decisions that matter here

- Split any touched Rust source file at 1,000 lines or more in the same change unless the user explicitly excludes it. Keep related items together and preserve caller paths. See [module boundaries](project-layout.md).
- Make invalid states hard to represent. Follow the existing ownership model. Justify extra allocations, indirection and shared mutation at the point of use. See [types and compatibility](type-safety.md).
- Propagate failures with meaningful context. Keep production paths free of panicking unwraps and expects. See [error handling](error-handling.md).
- Preserve cancellation, ordering, resource bounds and thread affinity across asynchronous boundaries. See [async patterns](async-patterns.md).
- Preserve the crate's safety and lint policies. Keep secrets, private addresses and host-specific details out of all artifacts. Apply [output security](security.md).

Read supporting files only for decisions that affect the task. Use the actual manifest, project architecture and local conventions when examples elsewhere differ.
