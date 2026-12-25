# allenhart.com

Personal portfolio, resume, and contact site for Allen D. Hart, styled to match the Hart family Cloudflare sites (`tree.allenhart.com`, `recipes.allenhart.com`, and `bookmarks.allenhart.com`).

## Live URLs & Hosting
- **Live Site:** https://www.allenhart.com (apex `https://allenhart.com` forwards to `www`)
- **Cloudflare Pages Project:** `allenhart-com` (`https://allenhart-com.pages.dev`)
- **DNS:** GoDaddy CNAME `www` → `allenhart-com.pages.dev`
- **Resume PDF:** Linked directly to Google Docs live PDF export (`1SoJWkd_oGDAouFYJ1zb67vE4RBAPeJe74peLcmDBXYE`)

## Structure
- `site/` — Static files deployed to Cloudflare Pages (`index.html`, `style.css`, `media/`, `favicon.png`, `apple-touch-icon.png`, `_headers`, `_redirects`, `robots.txt`)
- `assets/` — Original high-res brand artwork (`logo_hero_original.jpg` from `hart.jpg`, `logo_ring_original.jpg`, and portrait original)
- `deploy.ps1` — One-command Cloudflare Pages deploy script

## Local Preview & Deploy
```powershell
# Preview locally
python -m http.server 8781 --directory site --bind 127.0.0.1

# Deploy to Cloudflare Pages
.\deploy.ps1
```
