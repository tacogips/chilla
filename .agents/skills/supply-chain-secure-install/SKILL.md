---
name: supply-chain-secure-install
description: Review Cargo dependency additions, updates, lockfile changes and dependency audit policy before running third-party build code.
allowed-tools: Read, Write, Edit, Bash, Grep, Glob
user-invocable: true
---

# Cargo dependency review

## Before running build code

Review the proposed crate, exact release, registry or repository, recent ownership changes, maintenance, advisories, license and enabled features. Check for lookalike names and unexpected transitive dependencies. Prefer existing dependencies and stable standard library APIs when they meet the requirement. Verify compatibility with the declared minimum Rust version.

Review the manifest and lockfile diff against a trusted baseline, including new sources, checksums and unrelated upgrades. Preserve the tracked lockfile. A locked resolution prevents silent updates but says nothing about the trustworthiness of the resolved code.

Treat build scripts and procedural macros as executable dependencies. Cargo checks and language server initialization can execute them. Inspect untrusted manifests, Cargo configuration, wrappers and tool hooks as plain files in an isolated environment before allowing tooling to start. Never grant an untrusted build access to credentials or unrelated writable files.

## Inspect the resolved graph

For a trusted local configuration with dependencies already available, list build scripts and procedural macros from [Cargo metadata](https://doc.rust-lang.org/cargo/commands/cargo-metadata.html). This works for custom paths and separate build directories. Use a shell with pipefail and treat missing dependencies or tool failures as incomplete evidence.

```sh
set -o pipefail
CARGO_TERM_QUIET=true mise exec -- cargo metadata --format-version 1 --frozen |
  jq -r '.packages[] | . as $pkg | .targets[]
    | select(any(.kind[]; . == "custom-build" or . == "proc-macro"))
    | [$pkg.name, $pkg.version, .src_path] | @tsv'
```

For a host-only review, add `--filter-platform "$(mise exec -- rustc --print host-tuple)"` to the metadata command. Label the result as host-only. Missing cached packages can prevent a frozen scan of other platforms.

Inspect the relevant entry points and their imports for environment access, filesystem writes, network calls and subprocesses. Check activated features and reverse dependencies when a new capability appears. Keep machine paths out of reports.

## Policy and incidents

- Use project-managed cargo-audit for RustSec advisories. Apply cargo-deny policies for licenses, bans, registries and Git sources where configured. Check cargo-vet records when the project uses them. Do not grant blanket trust or certify unreviewed code.
- Keep CI locked to reviewed sources. Separate unprivileged builds from credentialed deployments. Pin third-party actions and tools. Limit permissions and review changes in build inputs before restoring shared caches.
- If compromise is suspected, stop builds and automatic analysis. Inspect the diff and cached sources from a trusted environment. Identify affected versions and exposed credentials, preserve evidence, and propose containment and a verified replacement. Obtain authorization before rotating secrets or contacting third parties.
