# Current Product Page Refresh

**Status**: Completed
**Design Reference**: design-docs/specs/design-product-website.md#current-viewer-features-and-icon-refresh
**Created**: 2026-11-16
**Last Updated**: 2026-11-16

## Scope and Deliverables

Refresh English and Japanese static product copy from the current viewer behavior.
Publish through the existing Cloudflare Worker. Preserve unrelated app changes.
No Rust or TypeScript interfaces change.

## Tasks

### TASK-001: Current feature copy
**Status**: Completed
**Parallelizable**: No
**Deliverables**: `pubpage/index.html`, `pubpage/ja/index.html`.
Update multi-file pair browsing, pane controls, rich previews, GitHub review,
search, keymap customization and zoom descriptions without a release-version claim.

### TASK-002: Favicon refresh
**Status**: Completed
**Parallelizable**: No
**Deliverables**: Versioned PNG favicon, four localized page icon links, build checks.
Use the approved viewer artwork with a tighter crop for small browser tabs.
Retain the compatibility favicon path and touch icon.

### TASK-003: Verify and deploy
**Status**: Completed
**Parallelizable**: No (depends on TASK-001 and TASK-002)
**Deliverables**: Build validation, responsive browser inspection where available,
Cloudflare deployment, live page and favicon verification, `pubpage/README.md`.

## Module Status

| Module | Status | Verification |
| --- | --- | --- |
| Localized content | Complete | Build and live bytes verified |
| Favicon | Complete | Live bytes and Chrome tab verified |
| Deployment | Complete | Cloudflare custom domains verified |

## Completion Criteria

- [x] Both locales reflect current viewer features
- [x] All four pages reference the refreshed favicon
- [x] Production build and deterministic validator pass
- [x] Responsive visual inspection completed or limitation recorded
- [x] Deployment and live content/icon checks pass

## Progress Log

### 2026-11-16
Located the existing Cloudflare product site and approved November 15 artwork.
Existing unrelated Rust/TypeScript edits are outside this static content task.

Build and validator passed. Native Chrome inspection covered English desktop and
Japanese 390px layouts; corrected keycap overlap with non-shrinking keycaps and
one-column mobile shortcuts. Development-only pair features are labeled.
Cloudflare version `e4ef3a56-b6aa-4148-bbe6-31b863edb887` serves all four HTML
routes and both icon URLs byte-for-byte matching the build. Live Japanese page
and viewer favicon inspected in Chrome after refresh. No app source changes.

Follow-up: removed the decorative hero tagline in both locales. Build validation
passed and deployment `47191784-2178-4c7f-8ce3-95be49de6d6e` completed. The user
then requested a full-page Runway design mockup using a real page capture;
reference inputs and generated concept are tracked separately in design-docs.
