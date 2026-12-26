# Chilla product page

Static bilingual product and privacy pages for
[`chilla-viewer.com`](https://chilla-viewer.com/), deployed with Cloudflare
Workers Static Assets.

## Local development

```bash
npm install
npm run dev
```

The local server listens on `http://127.0.0.1:5173/` by default.

## Validation and deployment

```bash
npm run check
npm audit --audit-level=high
npm run deploy
```

`npm run check` builds all four localized routes and runs deterministic checks
for output files, metadata, Worker redirects and errors, security headers, asset
budgets, and unresolved content markers.

The Cloudflare project is `chilla-product`. Its production custom domains are
`chilla-viewer.com` and `www.chilla-viewer.com`; the Worker permanently
redirects `www` to the apex hostname. Wrangler authentication remains outside
the repository.

## Asset provenance

### November 15 file viewer branding

Current branding uses Runway-generated graphite, ivory, and teal document/viewer
artwork. Generation requests, task IDs, source dimensions, and SHA-256 hashes are
recorded in `../doc/branding/`. `public/viewer.webp` derives from
`chilla-theme.png`; favicon, touch icon, and social card derive from
`chilla-icon.png`. English and Japanese hero imagery and metadata use the new
identity. Historical screenshots below are retained without retouching.

November 15 captures were taken from the 0.4.0 debug build window (1280x800 points, flattened onto white):

| Asset | Capture/source | Dimensions | SHA-256 |
| --- | --- | --- | --- |
| `public/screenshots/browse-fresh.jpg` | Actual app, repository README with the new artwork, file browser visible | 1280×800 | `6871c57b11179f7e3e85831433f9ba3e7351f448ac43c8aaa00edc5fc33be972` |
| `public/screenshots/pair-view.jpg` | Actual app, `chilla before.png after.png` pair view with old and new artwork | 1280×800 | `f07df1dfff27563f874e2ca1eaf84e1437c4f6ec4f6a50ed6605e7d51e1ae232` |

### September 9 design and capture history

The September page used a warm cream/sage/peach palette, rounded headings, the
original Chilla cat, and prominent Yazi-like browsing, keyboard navigation,
lightweight operation, and Git diff sections. English and Japanese share the
same layout. All content remains visible without JavaScript.

Fresh screenshots were taken on September 9, 2026 with Computer Use from the
current `target/debug/chilla` executable (September 9, 12:10 JST build), placed
in a temporary copy of the debug app bundle for unambiguous UI targeting.
No application source was changed or rebuilt for this website task.

| Historical asset | Capture/source | Dimensions | SHA-256 |
| --- | --- | --- | --- |
| `public/screenshots/browse-fresh.jpg` (replaced November 15) | Actual app, repository README, file browser visible, ignored entries hidden; 13:36 JST | 1277×768 | `64f417cd0976944d7d04463acb655c8dee084291ed2b45a00c32979f8bbe1803` |
| `public/screenshots/diff-fresh.jpg` | Actual app, local Git diff, README selected in split comparison; 13:37 JST | 1277×768 | `723a410d745179e10ebc4d370b8577a8b07a76bc485756de1707ba6e9798662a` |
| `public/cat.webp` (removed November 15) | Existing `doc/empty-state-cat.png`, WebP conversion | 1024×1536 | `797e20aac4d5dad56921ce6a12268d93ef81e622104891b65fbe8bb4fae73663` |
| `public/og.png` (superseded November 15) | Exact `src-tauri/icons/icon.png`, square social card | 512×512 | `35f682ce10b3e596e1bebae43e904878281c8e2c783ee04040fb6e090d8d22d8` |

Fresh screenshot WebP derivatives use `cwebp -q 86` and are about 54 and 90 KiB.
Screenshots are non-interactive and do not open when clicked. Captures are unretouched;
they show actual local app behavior and public repository documentation.
Observed keyboard behavior: `Shift+L` revealed the file browser and `g` opened
local Git diff. Selecting README displayed the actual split comparison.

### Legacy assets retained from the initial page

These older screenshots are no longer used in product-page HTML. Their sources
remain unchanged.

| Website asset | Source | Dimensions | SHA-256 |
| --- | --- | --- | --- |
| `public/screenshots/readme.png` | `doc/captures/readme-capture.png` | 1200×1330 | `0cb83e91878049e0a9167ccdf28d256176fd9f50a1dfa7ef2208d567c0e1f680` |
| `public/screenshots/git-diff.png` | `doc/captures/git-diff-capture.png` | 2912×1818 | `eb51deca7cf10eea8f47fa55352697ddc160c5057357cebfffd8f1a3500b7574` |
| `public/screenshots/movie.png` | `doc/captures/movie-capture.png` | 1200×1333 | `3a4bd1435fabb559a5da035a02507bef24ab3b577ae7f370ff099c56a0547b71` |
| `public/favicon.png` | `src-tauri/icons/icon.png`, resized with `sips` | 64×64 | `6f2101b90666cf80c4eb5bcca0889874df6a90ef5c2acb5b2e814d6a294fa697` |
| `public/apple-touch-icon.png` | `src-tauri/icons/icon.png`, resized with `sips` | 180×180 | `a07da1da78e4383631af36b877531a31cc6b3e76ceaad1f41876cc2857aa5f26` |

Responsive WebP derivatives were produced with `cwebp` at quality 80–82.

The original generated graphite social card was replaced with the real cat app
icon; the page uses a square summary social-card format.

## Redesign verification

- `npm run check` and `npm audit --audit-level=high` pass (zero vulnerabilities).
- Chrome responsive captures inspected at 1280px desktop and 390px mobile;
  the narrow layout was also inspected in Safari. No visible horizontal overflow.
- Mobile menu opens and its Keyboard link reaches `#keyboard`.
- The Japanese production page loads in Chrome over HTTPS.
- Live HTML and fresh screenshot assets return 200; `www` redirects with 301.
- Production Worker version: `40088fba-b9b8-402b-ae32-bfebb495659b`.
- Browser inspection found an automatically injected Cloudflare analytics
  script blocked by CSP. `Cache-Control: no-transform` now prevents that injection;
  live HTML contains only the local application script. See
  [Cloudflare's injection guidance](https://developers.cloudflare.com/web-analytics/faq/).

Browser automation had no connected backend, so visual verification used the
available Computer Use interface and Chrome's responsive-design controls.

The follow-up headline revision explicitly emphasizes terminal-style fast file
browsing. Hero type was reduced from 76px to a 54px desktop maximum and from
39–60px to 28–42px on mobile. The production build and validator passed again.

The installation follow-up adds numbered DMG and Homebrew instructions directly
to both pages, including prerequisites, launch commands, and an expandable
Homebrew upgrade guide. The hero includes a direct GitHub repository button.
The redundant open-source/account-free badges were removed at the user's request.
Deterministic checks cover the steps and repository link; production HTML was
verified after deployment.

Installation now appears immediately after the introduction, before screenshots
and detailed features. A section-order regression check covers both locales.
The performance label reads "Fast and responsive" / "軽快な動作"; related hero
copy and metadata use the same benefit-focused wording.

## Mac App Store links

Both product-page locales include the verified Chilla Viewer listing (app ID
`6810136995`) in the hero, installation guide, and footer. The Japanese page
uses the Japan storefront; the English page lets Apple select the storefront.
The existing DMG and Homebrew installation instructions remain available.

## November 16 current-feature refresh

Both locales now describe recursive filename/content search, custom keymaps,
structured-file and sandboxed HTML previews, preview zoom/panning, GitHub PR/
commit/compare review, and current multi-file pair behavior. Multi-file selection
and pane visibility shortcuts are explicitly identified as development-build
features; the existing comparison screenshot remains an authentic 0.4.0 capture.

All four HTML routes reference `/favicon-viewer-v2.png`, a 64×64 PNG derived from
the approved `doc/branding/chilla-icon.png`: trim transparent edges, resize to fit
60×60, and center on a transparent 64×64 canvas. `/favicon.png` serves the same
bytes for compatibility. SHA-256:
`6e1c665b24c3981798536f3c83924dcb151f86f98285f727dc307ef63065b8f4`.
The versioned URL refreshes browser favicon caches. Historical asset hashes
above describe their original versions.

Verification: `npm run check` passed through the deployment script. Chrome native
Computer Use inspection covered the English desktop page and Japanese 390px
comparison/keyboard layouts. Keycaps no longer shrink around long combinations;
mobile shortcuts use one column. The live Japanese page and new tab icon were
also inspected after a hard refresh. All four live HTML routes and both favicon
URLs returned 200 and matched the production build byte-for-byte; `www` reached
the canonical Japanese route.

Cloudflare production version: `e4ef3a56-b6aa-4148-bbe6-31b863edb887`.

The follow-up removes the decorative hero tagline from both languages at the
user's request. Build validation passed; Cloudflare version
`47191784-2178-4c7f-8ce3-95be49de6d6e`. A screenshot-guided full-page Runway
redesign is recorded separately under
`../design-docs/references/website-redesign-2026-11-16/`; generated mockups are
design references rather than deployed page screenshots.
