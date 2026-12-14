---
name: macos-notarization-release
description: Use when signing, notarizing, stapling, or validating macOS binaries, .app bundles, or Homebrew Cask/Formula releases for Rust projects with Apple Developer ID.
---

# macOS Notarization and Gatekeeper Release Guide (Rust)

Use this checklist whenever distributing macOS Rust binaries or `.app` bundles (via Homebrew Cask `.dmg`, Homebrew Formula `.tar.gz`, or direct GitHub Releases) so macOS Gatekeeper does not flag them as `Unnotarized Developer ID` on other Macs.

## Credential Safety

- Never print, paste, commit, or summarize actual Apple passwords, app-specific passwords, private keys, `.p12` contents, or `kinko` secret values.
- Use `kinko exec --env APPLE_SIGNING_IDENTITY,APPLE_ID,APPLE_PASSWORD,APPLE_TEAM_ID -- ...` to supply credentials without exposing values.

## `.app` Bundle + `.dmg` (Homebrew Cask)

Always notarize and staple the inner `.app` bundle **before** creating the `.dmg`. Homebrew Cask copies the `.app` into `/Applications` and discards the `.dmg`; an unstapled `.app` can be rejected as `Unnotarized Developer ID` on other Macs.

1. Sign nested executables first, then the `.app` bundle with hardened runtime and secure timestamp:
   ```bash
   codesign --force --options runtime --timestamp --sign "$APPLE_SIGNING_IDENTITY" "<App>.app/Contents/MacOS/<binary>"
   codesign --force --options runtime --timestamp --sign "$APPLE_SIGNING_IDENTITY" "<App>.app"
   codesign --verify --deep --strict --verbose=2 "<App>.app"
   ```
2. Notarize and staple the `.app` bundle before DMG creation:
   ```bash
   ditto -c -k --keepParent "<App>.app" "<App>.zip"
   /Applications/Xcode.app/Contents/Developer/usr/bin/notarytool submit "<App>.zip" \
     --apple-id "$APPLE_ID" --password "$APPLE_PASSWORD" --team-id "$APPLE_TEAM_ID" --wait
   rm -f "<App>.zip"
   /Applications/Xcode.app/Contents/Developer/usr/bin/stapler staple "<App>.app"
   /Applications/Xcode.app/Contents/Developer/usr/bin/stapler validate "<App>.app"
   spctl --assess --type execute --verbose=4 "<App>.app"
   syspolicy_check distribution "<App>.app"
   ```
3. Package the stapled `.app` into the `.dmg`, then sign, notarize, staple, and validate the `.dmg`:
   ```bash
   hdiutil create -quiet -fs HFS+ -format UDZO -volname "<Product>" -srcfolder "<work_dir>" "<out>.dmg"
   codesign --force --timestamp --sign "$APPLE_SIGNING_IDENTITY" "<out>.dmg"
   /Applications/Xcode.app/Contents/Developer/usr/bin/notarytool submit "<out>.dmg" \
     --apple-id "$APPLE_ID" --password "$APPLE_PASSWORD" --team-id "$APPLE_TEAM_ID" --wait
   /Applications/Xcode.app/Contents/Developer/usr/bin/stapler staple "<out>.dmg"
   /Applications/Xcode.app/Contents/Developer/usr/bin/stapler validate "<out>.dmg"
   spctl --assess --type open --context context:primary-signature --verbose=4 "<out>.dmg"
   ```

## Standalone Mach-O Binaries (Homebrew Formula `.tar.gz`)

Ad-hoc linker-signed Mach-O binaries trigger macOS Gatekeeper on other Macs. When Apple credentials are available:

1. Sign each Mach-O binary with `--options runtime --timestamp`:
   ```bash
   codesign --force --options runtime --timestamp --sign "$APPLE_SIGNING_IDENTITY" "$bin"
   codesign --verify --strict --verbose=2 "$bin"
   ```
2. Zip the signed binaries and submit to `notarytool --wait` so Apple records the CDHashes before creating the `.tar.gz`:
   ```bash
   ditto -c -k "$work_dir/bin" "$bin_zip"
   /Applications/Xcode.app/Contents/Developer/usr/bin/notarytool submit "$bin_zip" \
     --apple-id "$APPLE_ID" --password "$APPLE_PASSWORD" --team-id "$APPLE_TEAM_ID" --wait
   rm -f "$bin_zip"
   ```

## Troubleshooting Cached Gatekeeper Rejections (`syspolicyd`)

If a Mac previously attempted to open an unstapled or unnotarized version, `syspolicyd` can cache that rejection and reuse it even after an in-place upgrade. Replacing the installed `.app` with a fresh copy from the notarized `.dmg` (or running `brew uninstall --cask` followed by a fresh install) clears the cached verdict.
