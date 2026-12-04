# dotfiles

My macOS config.

## Set up

1. Run the installer. Confirm the Xcode Command Line Tools dialog if macOS shows one.

   ```sh
   curl -fsSL https://raw.githubusercontent.com/frodsan/dotfiles/master/install.sh | bash
   ```

   To replace files that already exist, add `-s -- --force`. Each one moves to `<name>.bak` first.

2. Put machine-specific and work settings in `~/.zshenv.local`, `~/.zprofile.local` and `~/.zshrc.local`. The installer creates them empty.
3. Put work rules for coding agents in each work repo's `AGENTS.local.md`, and add `@AGENTS.local.md` to its `CLAUDE.local.md` for Claude Code. opencode reads rules only up to the repo root.
4. In Herdr, open the custom settings with `⇧⌘,`. Add your commands.

## Coding agents

The files for coding agents live once in `.agents/`, and `install.sh` links them where each agent reads them:

| In the repo | Claude Code | opencode |
|---|---|---|
| `.agents/AGENTS.md` | `~/.claude/CLAUDE.md` | `~/.config/opencode/AGENTS.md` |
| `.agents/rules/ruby.md` | `~/.claude/rules/ruby.md` | `instructions` in `~/.config/opencode/opencode.jsonc` |
| `.agents/skills/<name>` | `~/.claude/skills/<name>` | `~/.agents/skills/<name>` |

Write a skill so any agent can follow it: no `$ARGUMENTS`, no `` !`command` `` lines and no tool names of one agent.
