# GitHub Copilot / Agent Instructions

Purpose
-------
This repository contains personal Fish shell configuration and small utility scripts (under `conf.d/` and `functions/`). These instructions help AI assistants (Copilot-style agents) interact safely and productively with the project.

Repo type
---------
- Personal dotfiles and CLI helpers for Linux (Fish shell).
- No build/test system or CI detected; treat this as configuration and utilities, not an application.

Safety-first rules for automated agents
-------------------------------------
1. Never execute scripts or functions automatically. Always provide a clear, human-readable plan describing exactly what will run and what will change. Require explicit human confirmation before any execution.
2. Flag destructive operations (any `rm`, `mv`, `mv -f`, overwrite, or in-place edits) and require an explicit `--allow-destructive` approval from the user before proposing or running them.
3. Prefer dry-run mode. When suggesting changes to mutating scripts (e.g., `img-opt`), provide a dry-run patch or an alternative that does not perform writes unless the user explicitly opts in.
4. Avoid network calls by default. If a task requires network access (e.g., `myip`), call it only after user approval.
5. Prefer editing for clarity and safety: add `--dry-run` or `--count` flags to long-running or infinite-loop scripts and suggest non-destructive defaults.

What agents should check before proposing changes
------------------------------------------------
- Identify affected files and list exact file paths.
- List required external commands and packages (ImageMagick, smartmontools, ss, fnm, pnpm, etc.).
- Note platform/privilege needs (sudo, root, systemctl access).
- Indicate whether the change is reversible and whether backups will be created.

Recommended content to include in PRs or patches
-----------------------------------------------
- A short rationale for the change (1–2 lines).
- A non-destructive test plan or smoke-check showing expected output.
- `diff` example or patch that can be applied as a dry-run.
- A recovery plan (how to restore previous state or undo the patch).

Files and locations of interest
-------------------------------
- `config.fish` — main interactive configuration.
- `conf.d/` — modular config pieces loaded at startup.
- `functions/` — executable utility scripts; review these thoroughly.

Suggested example prompts for this repo
--------------------------------------
- "Summarize each script in `functions/` and list side effects (files written, external cmds, infinite loops)."
- "Create a non-destructive `--dry-run` implementation for `functions/img-opt.fish` and keep originals in a `backups/` folder."
- "Add a `--count` or `--duration` option to `functions/fake_laravel_logs.fish` so it doesn't run indefinitely."
- "Generate a short `README.md` describing required system packages and safe usage examples."

Suggested agent customizations (applyTo rules)
---------------------------------------------
- Always require explicit approval before running or modifying anything in `functions/` or `conf.d/`.
- For any proposed change that includes `mv`, `rm`, `dd`, or direct writes to `$HOME`, treat it as destructive and escalate for confirmation.
- Run static analysis (grep for `rm|mv|curl|wget|sudo|systemctl|apt|dnf|pacman`) and provide a safety summary before applying patches.

Next steps (optional work I can do)
----------------------------------
1. Add a short `README.md` with dependency install commands and usage examples.
2. Implement a safe dry-run patch for `functions/img-opt.fish` and add backups.
3. Add a `--count` demo mode for `functions/fake_laravel_logs.fish`.

If you'd like, I can implement any of the items above. Which should I do first?
