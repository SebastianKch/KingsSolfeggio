$ErrorActionPreference = "Stop"

Write-Host "Repository: $(git rev-parse --show-toplevel)"
Write-Host "Branch: $(git branch --show-current)"
Write-Host "HEAD: $(git rev-parse HEAD)"
Write-Host ""
Write-Host "Status:"
git status --short
Write-Host ""
Write-Host "Latest tags:"
git tag --sort=-creatordate | Select-Object -First 5
Write-Host ""
Write-Host "Recent commits:"
git log -n 5 --oneline --decorate
Write-Host ""
Write-Host "Preflight complete. Verify the restore commit/tag before making changes."
