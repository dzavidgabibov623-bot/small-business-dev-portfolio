# Workflow

This project is already connected to GitHub and Vercel.

## Production

- The `main` branch is the production branch.
- Every push to `main` updates GitHub and triggers a new production deployment on Vercel.

## Preview branches

- Any non-`main` branch can be used for isolated work.
- Pushing that branch updates GitHub and triggers a Vercel preview deployment.

## Commands

Publish current changes from the current branch:

```bash
bash scripts/publish.sh "Update hero section"
```

Create or switch to a separate branch and push it to GitHub:

```bash
bash scripts/start-branch.sh hero-redesign
```

## Practical rule

- If you want the live site updated, work on `main` and publish from `main`.
- If you want a safe draft version first, work in another branch and publish that branch.
