# Fish shell config and utilities

Personal Fish shell configuration and small CLI helper scripts.

Files of interest
- [config.fish](config.fish) — main interactive config
- [conf.d/](conf.d/) — modular config pieces loaded at startup
- [functions/](functions/) — utility scripts (non-destructive by default)
- [.github/copilot-instructions.md](.github/copilot-instructions.md) — agent rules and safety notes

Quick notes
- This repo is dotfiles and small utilities for Linux (Fish shell).
- Before running any scripts in `functions/`, review them and prefer dry-run modes.

Prepare and publish
1. Initialize a git repo (if you haven't):

```bash
git init
git add .
git commit -m "chore: initial import of fish config"
git branch -M main
git remote add origin <YOUR_GIT_REMOTE_URL>
git push -u origin main
```

2. Replace `<YOUR_GIT_REMOTE_URL>` with your GitHub repo URL.

Safety & contributor notes
- See [.github/copilot-instructions.md](.github/copilot-instructions.md) for automation and safety rules.
- Avoid running scripts that perform destructive operations unless you inspected them and have backups.

License
- This repository includes an MIT license by default. Change or remove as desired.
