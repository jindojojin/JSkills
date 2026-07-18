# JSkills

- This repository distributes portable Agent Skills, not an application. The editable source skills are the immediate subdirectories of `drawio/`; each contains `SKILL.md` and optional tool metadata in `agents/openai.yaml`.
- Keep the directory names underscore-separated (for example, `drawio_erd`), but keep each `SKILL.md` frontmatter `name` hyphenated (for example, `drawio-erd`), as required by the Agent Skills format.
- Skills must work with any available Draw.io MCP server: instruct agents to inspect runtime MCP tools rather than naming a specific server or tool. When a Draw.io artifact is requested, require an editable `.drawio` file, not Mermaid, an image, or prose.
- `scripts/install.sh` and `scripts/install.ps1` discover only immediate `drawio/` directories, sort them, and read each skill's `description:` from `SKILL.md`; new skills must preserve that layout and frontmatter.
- List skills or syntax-check the Unix installer with `./scripts/install.sh --list` and `bash -n scripts/install.sh`. There is no automated test suite or build configuration.
- Installers copy skills to Codex, Claude Code, or OpenCode targets. Use `--force`/`-Force` only when replacement is intended: the existing target is moved to a timestamped `*.backup.*` sibling.
- Use `CODEX_SKILLS_DIR`, `CLAUDE_SKILLS_DIR`, or `OPENCODE_SKILLS_DIR` to direct installation to a disposable target when testing changes; do not write into a developer's live tool configuration by default.
