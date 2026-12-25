# Deploy allenhart.com (site/) to Cloudflare Pages
# Project: https://allenhart-com.pages.dev (and https://www.allenhart.com / https://allenhart.com)
$ErrorActionPreference = "Stop"

Push-Location $PSScriptRoot
try {
  Write-Host "Deploying allenhart.com (site/) to Cloudflare Pages (allenhart-com)..." -ForegroundColor Cyan
  npx --yes wrangler pages deploy site --project-name=allenhart-com --branch=main --commit-dirty=true
} finally {
  Pop-Location
}
