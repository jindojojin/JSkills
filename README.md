# JSkills

Personal collection of portable agent skills. The first group, `skills`, contains editable workflow skills that use available MCP tooling when needed.

## Skills

| Folder | Skill name | Purpose |
| --- | --- | --- |
| `skills/drawio_erd` | `drawio-erd` | Entity-relationship diagrams |
| `skills/drawio_sequence_diagram` | `drawio-sequence-diagram` | UML sequence diagrams |
| `skills/drawio_class_diagram` | `drawio-class-diagram` | UML class diagrams |
| `skills/drawio_flow_diagram` | `drawio-flow-diagram` | Process and decision flow diagrams |
| `skills/api_documentation` | `api-documentation` | Grouped API documentation in Markdown |

The underscore folder prefix follows this repository's naming convention. The frontmatter uses portable hyphenated skill names required by the Agent Skills format.

## Install

The installers show the available skills and let you choose by number. They copy skills (rather than symlink them), so the receiving tool has a self-contained installation.

macOS / Linux:

```bash
./scripts/install.sh
./scripts/install.sh --tool all --skills all
```

Windows PowerShell:

```powershell
.\scripts\install.ps1
.\scripts\install.ps1 -Tool all -Skills all
```

Use `--force` (PowerShell: `-Force`) only to replace an installed skill. The installer moves the previous folder to a timestamped sibling backup first.

## Target directories

| Tool | macOS / Linux | Windows |
| --- | --- | --- |
| Codex | `~/.agents/skills` | `%USERPROFILE%\.agents\skills` |
| Claude Code | `~/.claude/skills` | `%USERPROFILE%\.claude\skills` |
| OpenCode | `${XDG_CONFIG_HOME:-~/.config}/opencode/skill` | `%APPDATA%\opencode\skill` |

Set `CODEX_SKILLS_DIR`, `CLAUDE_SKILLS_DIR`, or `OPENCODE_SKILLS_DIR` to override a target directory. Restart the relevant tool after installation. Configure the Draw.io MCP server separately in that tool; the skills intentionally inspect the tools exposed at runtime instead of relying on a fixed server/tool name.
