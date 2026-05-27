---
name: gitlab-sync
description: "Sync ~/.openclaw configuration to/from a GitLab repository. Use for backup, restore, or version control of OpenClaw config."
metadata:
  openclaw:
    requires:
      bins: ["git"]
      env: ["OPENCLAW_GITLAB_REPO"]
    primaryEnv: "OPENCLAW_GITLAB_REPO"
homepage: ""
allowed-tools:
  - bash
  - read
  - write
  - edit
  - glob
---

# GitLab Sync

Sync `~/.openclaw/` configuration directory with a GitLab repository.

## When to use
- User asks to backup openclaw config to GitLab
- User asks to restore openclaw config from GitLab
- User asks to sync openclaw config
- User asks about config version history

## Commands

### `/gitlab-sync push`
Backup local config to GitLab:
1. `cd ~/.openclaw` and verify it's a git repo (init if not)
2. Set remote origin to `$OPENCLAW_GITLAB_REPO` if not set
3. Stage all non-sensitive files (respect `.gitignore`)
4. Commit with message `"config backup $(date +%Y-%m-%d_%H:%M:%S)"`
5. Push to GitLab remote (e.g. `git push -u origin main`)

### `/gitlab-sync pull`
Restore config from GitLab:
1. If `~/.openclaw` is not a git repo, `git clone $OPENCLAW_GITLAB_REPO ~/.openclaw`
2. Otherwise `git pull origin main`
3. Report what changed

### `/gitlab-sync status`
Show sync status:
1. Show git status (`git status --short`)
2. Show last commit info
3. Show remote URL

### `/gitlab-sync schedule [interval]`
Set up auto-sync cron job (e.g. `6h`, `daily`, `weekly`).
Uses openclaw cron tool to schedule periodic push.

## Safety rules
- NEVER commit sensitive files: `auth-profiles.json`, `auth.json`, `exec-approvals.json`, files matching `*token*`, `*secret*`, `*credential*`
- Always use `.gitignore` to exclude sensitive patterns
- Ask user before overwriting local changes on pull
- Ensure `OPENCLAW_GITLAB_REPO` env var is set before operations

## Common patterns
- `openclaw config set skills.entries.gitlab-sync.env.OPENCLAW_GITLAB_REPO "https://gitlab.com/user/openclaw-config.git"`
- `export OPENCLAW_GITLAB_REPO="git@gitlab.com:user/openclaw-config.git"`
