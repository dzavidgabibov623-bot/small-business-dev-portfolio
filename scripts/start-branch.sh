#!/usr/bin/env bash
set -euo pipefail

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "ERROR: current directory is not a git repository." >&2
  exit 1
fi

branch_name="${1:-}"

if [ -z "$branch_name" ]; then
  echo "Usage: scripts/start-branch.sh <branch-name>" >&2
  exit 1
fi

if git show-ref --verify --quiet "refs/heads/$branch_name"; then
  git checkout "$branch_name"
else
  git checkout -b "$branch_name"
fi

git push -u origin "$branch_name"

echo "Branch '$branch_name' is ready."
echo "Pushes to this branch will update GitHub and create/update a Vercel preview deployment."
