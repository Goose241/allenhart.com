# Optional: Allow Google Chrome on this Windows PC to install and auto-update
# allenhart.com extensions directly from https://www.allenhart.com/extensions/updates.xml
# Run in an Administrator PowerShell prompt, then restart Chrome.

$ErrorActionPreference = "Stop"

$sourcesKey   = "HKLM:\SOFTWARE\Policies\Google\Chrome\ExtensionInstallSources"
$allowlistKey = "HKLM:\SOFTWARE\Policies\Google\Chrome\ExtensionInstallAllowlist"

New-Item -Path $sourcesKey -Force | Out-Null
New-Item -Path $allowlistKey -Force | Out-Null

# Trust https://www.allenhart.com/extensions/* as an install/update source
Set-ItemProperty -Path $sourcesKey -Name "100" -Value "https://www.allenhart.com/extensions/*" -Type String

# Allowlist both signed allenhart.com Extension IDs
Set-ItemProperty -Path $allowlistKey -Name "100" -Value "ejhnanheekcaldejlflkbpmoajoekncp" -Type String
Set-ItemProperty -Path $allowlistKey -Name "101" -Value "pacmfimmkdmghagjlhjkpinfieccdcbj" -Type String

Write-Host "Configured Chrome to trust and auto-update allenhart.com extensions!" -ForegroundColor Cyan
Write-Host "  Chrome Theme ID : ejhnanheekcaldejlflkbpmoajoekncp"
Write-Host "  Google Suite ID : pacmfimmkdmghagjlhjkpinfieccdcbj"
Write-Host "Restart Chrome (chrome://restart), then open https://www.allenhart.com/extensions/ to install the .crx packages."
