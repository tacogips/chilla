#!/usr/bin/env bash
set -euo pipefail

project_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd -P)"
bundle="$(mise where github:AeneasVerif/aeneas)"
if [[ "${1:-}" == toolchain ]]; then
  rustup toolchain install "$("$bundle/charon" toolchain-version)" \
    --profile minimal --component rustc-dev --component llvm-tools --component rust-src --component miri
  exit
fi

backend="$bundle/backends/lean"
lean_toolchain="$(cat "$backend/lean-toolchain")"
lean_version="${lean_toolchain##*:v}"

case "$(lean --version)" in
  *"version $lean_version,"*) ;;
  *) printf 'The Aeneas backend requires Lean %s.\n' "$lean_version" >&2; exit 1 ;;
esac

case "${1:-}" in
  setup)
    # Fetch the Mathlib dependency closure used by the bundled Lean backend.
    imports="$(
      find "$backend/Aeneas" -name '*.lean' -exec awk '
        /^(public |private |meta )*import (Mathlib|Batteries|Aesop|Qq)([. ]|$)/ {
          sub(/^(public |private |meta )*import /, "")
          print $1
        }
      ' {} + | sort -u
    )"
    if [[ -z "$imports" ]]; then
      printf 'Could not find the bundled Aeneas backend imports.\n' >&2
      exit 1
    fi
    modules=()
    while IFS= read -r module; do modules+=("$module"); done <<< "$imports"
    (cd "$backend" && lake exe cache get "${modules[@]}")
    ;;
  smoke)
    cd "$project_root"
    artifact_root="$project_root/target/aeneas"
    mkdir -p "$artifact_root"
    output="$(mktemp -d "$artifact_root/run.XXXXXX")"
    export CARGO_TARGET_DIR="$artifact_root/cargo"

    "$bundle/charon" cargo --preset=aeneas --sysroot=default --format=json \
      --start-from crate::hello --dest-file="$output/starter.llbc" \
      -- --lib
    "$bundle/aeneas" -backend lean -abort-on-error -warnings-as-errors -no-progress-bar \
      -namespace VerifiedRust -dest "$output" "$output/starter.llbc"

    backend_path="$(cd "$backend" && lake env printenv LEAN_PATH)"
    cp verification/aeneas/Proof.lean "$output/Proof.lean"
    (
      cd "$output"
      export LEAN_PATH="$output:$backend_path"
      lean -DwarningAsError=true -o Starter.olean Starter.lean
      lean -DwarningAsError=true Proof.lean
    )
    printf 'Aeneas proof check passed. Artifacts: %s\n' "$output"
    ;;
  *)
    printf 'Usage: %s toolchain|setup|smoke\n' "$0" >&2
    exit 2
    ;;
esac
