#!/usr/bin/env bash
set -e # stop at the first error

# never ship straight from main
if [ "$(git branch --show-current)" = "main" ]; then
  echo "Create a branch first"; exit 1
fi

git push -u origin HEAD                 # upload the branch
gh pr create --fill-verbose --base main   # includes your commit descriptions
gh pr merge --auto --merge              # merge once checks pass, keeping your commits