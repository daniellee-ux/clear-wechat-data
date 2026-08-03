# Clear WeChat Data

An open Agent Skill for locating, measuring, and safely clearing local WeChat for Mac attachments and caches without deleting chat databases or account settings.

## What it does

- Finds WeChat 4.x account data under the macOS app container.
- Explains where sent and received documents, images, videos, caches, and temporary data are stored.
- Measures storage use, including a Finder-based fallback when macOS privacy controls block command-line access.
- Works with UI automation, terminal-only access, or guided manual Finder steps.
- Cleans only the scope approved by the user.
- Protects chat databases, account configuration, and unrelated Trash items by default.

## No Computer Use required

Computer Use is optional. The skill selects the safest available mode:

- **UI-assisted:** operates and verifies Finder or WeChat through an available UI capability.
- **Terminal-only:** measures files, quits WeChat normally, and isolates approved items in a dedicated Trash staging directory using shell access.
- **Guided manual:** gives exact Finder steps when both UI automation and protected filesystem access are unavailable.

If macOS privacy controls prevent independent access, the skill labels results as user-reported and refuses to claim that cleanup or permanent deletion was verified. It never treats a partial permission-blocked size result as complete.

## Install once, use across coding agents

Clone the repository into a stable location, then run the installer:

```bash
git clone https://github.com/daniellee-ux/clear-wechat-data.git ~/.local/share/clear-wechat-data
~/.local/share/clear-wechat-data/install.sh
```

The installer creates symbolic links to the single `clear-wechat-data/` source directory:

| Coding agent | Discovery path used |
|---|---|
| OpenAI Codex | `~/.agents/skills/clear-wechat-data` |
| Cursor | `~/.agents/skills/clear-wechat-data` |
| Gemini CLI | `~/.agents/skills/clear-wechat-data` |
| GitHub Copilot | `~/.agents/skills/clear-wechat-data` |
| OpenCode | `~/.agents/skills/clear-wechat-data` |
| Claude Code | `~/.claude/skills/clear-wechat-data` |

This follows the shared Agent Skills convention supported by [Codex](https://learn.chatgpt.com/docs/build-skills), [Cursor](https://cursor.com/docs/skills), [Gemini CLI](https://geminicli.com/docs/cli/using-agent-skills/), [GitHub Copilot](https://docs.github.com/en/copilot/how-tos/copilot-on-github/customize-copilot/customize-cloud-agent/add-skills), and [OpenCode](https://opencode.ai/docs/skills). Claude Code uses its documented [`~/.claude/skills`](https://code.claude.com/docs/en/slash-commands) location.

Because every link points to the same checkout, one `git pull` updates the skill for every installed agent:

```bash
git -C ~/.local/share/clear-wechat-data pull --ff-only
~/.local/share/clear-wechat-data/install.sh --check
```

Keep the cloned repository in place after installation. Moving or deleting it will break the symbolic links.

## Use

Ask your coding agent naturally, for example:

> Find how much space WeChat attachments and caches use, then safely clear the local copies while preserving chat history and settings.

You can also invoke `clear-wechat-data` explicitly from agents that expose installed skills as slash commands.

## Safety model

The skill starts with read-only discovery and measurement. It treats local attachments as user-content risk, preserves `db_storage`, `config`, and related account state, prefers moving approved files to Trash, and requires a fresh confirmation before permanent deletion.

Deleting local chat attachments can make older files unavailable from WeChat, especially when they can no longer be downloaded from the server. Review the measured scope before approving cleanup.

## Check or uninstall

```bash
~/.local/share/clear-wechat-data/install.sh --check
~/.local/share/clear-wechat-data/uninstall.sh
```

The uninstaller removes only symbolic links that point to this checkout. It never deletes the skill source or a real directory.

## Development

The distributable skill lives in `clear-wechat-data/`. Repository documentation and installation utilities stay outside that directory so the skill package remains portable and its folder name matches its skill name.

## License

[MIT](LICENSE)
