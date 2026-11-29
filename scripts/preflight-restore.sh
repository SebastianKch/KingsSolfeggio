#!/usr/bin/env bash
set -euo pipefail

echo "Repository: $(git rev-parse --show-toplevel)"
echo "Branch: $(git branch --show-current)"
echo "HEAD: $(git rev-parse HEAD)"
echo
echo "Status:"
git status --short

echo
echo "Latest tags:"
git tag --sort=-creatordate | head -n 5 || true

echo
echo "Recent commits:"
git log -n 5 --oneline --decorate

echo
echo "Preflight complete. Verify the restore commit/tag before making changes."
