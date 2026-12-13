---
name: supply-chain-secure-code
description: Review or implement Rust trust boundaries involving credentials, subprocesses, untrusted paths, outbound requests, build scripts or procedural macros.
allowed-tools: Read, Write, Edit, Bash, Grep, Glob
user-invocable: true
---

# Rust trust boundaries

Trace the untrusted input, the authority of the operation and the failure path. Focus on the boundaries touched by the change.

- **Secrets**. Load only the credentials needed for the operation through the configured provider. Use kinko for secret-dependent commands. Keep values out of source, compiler inputs, logs, errors, Debug output, process arguments and fixtures. Redact at the boundary and minimize copies and lifetime. Use existing zeroizing secret types where appropriate.
- **Processes**. Use a trusted executable and argument vectors. Check for option injection, clear inherited secrets and allow only necessary environment entries. Configure the child directly, avoiding process-wide environment mutation. Bound time and output, check exit status and clean up children on cancellation.
- **Files**. Distinguish reads of existing files from creation. Handle absolute paths, parent traversal, symlinks and races. Canonicalization alone cannot secure a later open in a mutable directory. Prefer directory-relative capabilities or safe platform abstractions when another actor can replace paths.
- **Network**. Enforce the product's scheme, host and port policy on parsed URLs. Check redirects and actual destinations, including local and metadata services. Keep TLS verification enabled. Bound response sizes and time. Never execute unverified downloads. Authenticate provenance and compare against an independently trusted digest or signature.
- **Build inputs**. Minimize features and dependencies. Keep build scripts deterministic, declare their inputs and confine generated files to OUT_DIR. Avoid network access and secret reads. Review compile-time file inclusion and macro execution. Use the dependency review skill for graph changes or suspected compromise.

Report concrete findings with paths, impact and a safe regression case. Avoid reproducing sensitive inputs. Stop execution of suspected compromised code and inspect the relevant sources from a trusted environment.
