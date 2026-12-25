# allenhart.com & bookmarks.allenhart.com — Compact Handoff

**Last Updated:** 2026-12-22 | **Archived Thread:** `088415dc-8694-44c8-9261-7f1c5dfe5ec5` (468 turns)

## Current State
- Split out of `New Website Project` into standalone sibling folders:
  - `C:\Users\me\OneDrive\Documents\AntiGravity\allenhart.com` (`deploy.ps1`, `site/index.html`)
  - `C:\Users\me\OneDrive\Documents\AntiGravity\bookmarks.allenhart.com` (`deploy.ps1`, `wrangler.jsonc`, `site/index.html`, `site/app.js`)
- **Latest Deployments:**
  - Both sites live on Cloudflare Pages with Option 2 full-bleed transparent favicons (`/favicon.png?v=5`).
  - `bookmarks.allenhart.com`: Added unified `resolveFaviconUrl()` in `site/app.js` using official Google product icons (`gstatic.com`), subdomain-aware `domain_url=` lookups, and native neon heart icons for `tree.allenhart.com` and `recipes.allenhart.com`.

## Next Steps (if continuing)
- Open `allenhart.com` or `bookmarks.allenhart.com` directly as its own project and start a **fresh chat** referencing `@HANDOFF.md` + `README.md`.
