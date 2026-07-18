# JSkills

Personal collection of portable agent skills. The first group, `drawio`, contains editable diagram workflows that use an available Draw.io MCP server.

## Skills

| Folder | Skill name | Purpose |
| --- | --- | --- |
| `drawio/drawio_erd` | `drawio-erd` | Entity-relationship diagrams |
| `drawio/drawio_sequence_diagram` | `drawio-sequence-diagram` | UML sequence diagrams |
| `drawio/drawio_class_diagram` | `drawio-class-diagram` | UML class diagrams |
| `drawio/drawio_flow_diagram` | `drawio-flow-diagram` | Process and decision flow diagrams |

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
