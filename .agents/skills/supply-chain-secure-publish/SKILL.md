---
name: supply-chain-secure-publish
description: Prepare or audit a crates.io release, including package contents, authentication, publishing permissions and incident response.
allowed-tools: Read, Write, Edit, Bash, Grep, Glob
user-invocable: true
---

## Required Email Privacy Check

Follow the **Git Email Privacy Gate** in the repository-root `AGENTS.md` before
any commit, tag, or push in this workflow, including delegated operations and
release/tap checkouts. Recheck the final staged snapshot and commit message,
verify raw author/committer/tagger metadata, and scan every outgoing ref's history
before pushing. A private-address match or incomplete check blocks the Git
operation; automatic/non-blocking workflow steps do not waive this gate.

# Supply Chain Secure Publish (Cargo / crates.io)

Use only for a release or registry administration task. Distinguish preparing a release from authorization to publish, yank, change owners or contact users. Follow the repository's release and credential policies.

## crates.io authentication

Use trusted publishing when configured. Otherwise create a scoped token in the registry UI. [Cargo login](https://doc.rust-lang.org/cargo/commands/cargo-login.html) stores an existing token through a credential provider. Keep it out of command arguments, generated files and logs. Use kinko for secret-dependent local commands.

Keep tokens scoped to the intended crate and operation. Use separate local and CI tokens with expiration within 90 days. Store them in the approved secret manager. Expose tokens only to the authorized publish step. Review build scripts before running packaging with access to credentials. Treat the default Cargo credential file as plaintext and restrict permissions.

## Pre-publish checks

Review the package file list, archive size and include rules. Exclude secrets, credentials, keys, certificates, environment files and real user data. Confirm the license, documentation, sources and required build inputs are present. Check build scripts for network access, unnecessary reads and external commands.

Review the locked dependencies, advisories, licenses and configured policies. Retain all required CI and release gates. Inspect the packaged archive, including generated files. Verify it builds from the packaged contents and perform a dry run against the intended registry. Previewing with `--no-verify` alone is insufficient.

## CI/CD publishing

Restrict publishing to authorized releases on protected tags. Pin external actions by full commit SHA. Keep repository permissions read-only and scope registry credentials or OIDC privileges to the publish job. Require the project's audit, test, lint and locked packaging checks before publishing. Confirm the crate, version and registry and check whether a timed-out upload already succeeded before retrying.

## Ownership and incident response

Limit registry ownership to active maintainers or trusted teams. Review owner changes and rotate affected credentials when access changes.

For a suspected compromise, identify affected versions and credentials. Prepare an authorized response covering token revocation, yanking affected releases, publishing a clean patch from trusted sources, a RustSec advisory and downstream notification. Yanking keeps the archive available to existing lockfiles and prevents normal new resolution. It does not free the version number for reuse.

## References

- [crates.io Policies](https://crates.io/policies)
- [Cargo - Publishing on crates.io](https://doc.rust-lang.org/cargo/reference/publishing.html)
- [RustSec Advisory Database](https://rustsec.org/)
- [cargo-audit](https://github.com/RustSec/rustsec/tree/main/cargo-audit)
- [cargo-deny](https://github.com/EmbarkStudios/cargo-deny)
