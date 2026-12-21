# Phase 02 — Git Repository Management

## Objective
Use Git and GitHub to version-control the enterprise DevOps project and maintain a traceable history of implementation changes.

## Implementation
- Repository initialization and remote configuration.
- Staging, committing, and reviewing changes.
- Main branch and remote tracking.
- GitHub push, fetch, and pull workflow.
- Commit history for project auditing.

## Verification commands

```bash
git status
git branch -vv
git remote -v
git log --oneline --graph --decorate -15
git fetch origin
git log --oneline --decorate -5 origin/main
```

## Evidence
GitHub commit history: https://github.com/Rakesh62041/enterprise-devops-project/commits/main/

A terminal screenshot of `git log --oneline --graph --decorate -15` is the remaining Phase 02 visual evidence. Capture the actual command output on the EC2 host and add it as `screenshots/phase-02-git-history.png`. No fabricated screenshot is included.

## Result
GitHub is the remote source of truth for project code, documentation, and change history.
