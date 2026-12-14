# Optional Rust verification

Run these commands from the project root.

```sh
mise -E aeneas install
mise -E aeneas run formal:aeneas:setup
mise -E aeneas run formal:aeneas:smoke
```

Setup installs Charon's pinned Rust nightly with `rustup` and fetches the
Mathlib dependencies that the bundled Lean backend imports. The upstream
bundle supports Apple Silicon macOS, ARM64 Linux, and x86-64 Linux. See the
[Aeneas release](https://github.com/AeneasVerif/aeneas/releases/tag/nightly-2026.11.28-b434e6e).

The smoke task extracts a selected Rust function with Charon, translates it to
Lean with Aeneas, and checks the proofs in [Proof.lean](Proof.lean) with
warnings treated as errors. Each run writes its LLBC and generated Lean files
under `target/aeneas/`. Regular Cargo and Lean tasks use the base mise
configuration.

The starter proof checks the greeting from `src/lib.rs`. To verify another
function, select its fully qualified item path in `check.sh` and update
`Proof.lean` with the property you want to prove.
