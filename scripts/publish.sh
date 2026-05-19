#!/usr/bin/env bash
set -euo pipefail

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "ERROR: current directory is not a git repository." >&2
  exit 1
fi

branch="$(git branch --show-current)"

if [ -z "$branch" ]; then
  echo "ERROR: could not determine current git branch." >&2
  exit 1
fi

if ! git remote get-url origin >/dev/null 2>&1; then
  echo "ERROR: git remote 'origin' is not configured." >&2
  exit 1
fi

commit_message="${1:-Update site}"

if [ -z "$(git status --short)" ]; then
  echo "No local changes to publish."
  exit 0
fi

git add -A
git commit -m "$commit_message"
git push origin "$branch"

if [ "$branch" = "main" ]; then
  echo "Published to GitHub branch '$branch'. Vercel production will update automatically."
else
  echo "Published to GitHub branch '$branch'. Vercel preview will update automatically."
fi
