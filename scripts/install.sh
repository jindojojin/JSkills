#!/usr/bin/env bash
# Install one or more skills from this repository into Codex, Claude Code, or OpenCode.
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
repo_root="$(cd -- "$script_dir/.." && pwd)"
skills_root="$repo_root/drawio"

tool=""
skills_arg=""
force=0

usage() {
  cat <<'EOF'
Usage: ./scripts/install.sh [--tool codex|claude|opencode|all] [--skills all|1,2,...] [--force]

Without --skills, the script lists available skills and asks which ones to install.
Without --tool, it asks which AI tool should receive them.
--force preserves an existing installed skill as a timestamped sibling backup before replacing it.
EOF
}

while (($#)); do
  case "$1" in
    --tool) tool="${2:-}"; shift 2 ;;
    --skills) skills_arg="${2:-}"; shift 2 ;;
    --force) force=1; shift ;;
    --list) find "$skills_root" -mindepth 1 -maxdepth 1 -type d -exec basename {} \; | sort; exit 0 ;;
    -h|--help) usage; exit 0 ;;
    *) printf 'Unknown option: %s\n' "$1" >&2; usage >&2; exit 2 ;;
  esac
done

skills=()
while IFS= read -r skill; do
  skills+=("$skill")
done < <(find "$skills_root" -mindepth 1 -maxdepth 1 -type d -exec basename {} \; | sort)
((${#skills[@]})) || { echo 'No skills found.' >&2; exit 1; }

printf 'Available skills:\n'
for i in "${!skills[@]}"; do
  description="$(sed -n '/^description:/{s/^description:[[:space:]]*//;p;q;}' "$skills_root/${skills[$i]}/SKILL.md")"
  printf '  %d) %s — %s\n' "$((i + 1))" "${skills[$i]}" "$description"
done

if [[ -z "$skills_arg" ]]; then
  read -r -p 'Choose skill numbers (comma-separated, or all): ' skills_arg
fi
if [[ -z "$tool" ]]; then
  read -r -p 'Target tool (codex, claude, opencode, or all): ' tool
fi

case "$tool" in codex|claude|opencode|all) ;; *) echo 'Invalid tool.' >&2; exit 2 ;; esac

selected=()
if [[ "$skills_arg" == 'all' ]]; then
  selected=("${skills[@]}")
else
  IFS=',' read -r -a numbers <<< "$skills_arg"
  for number in "${numbers[@]}"; do
    number="${number//[[:space:]]/}"
    [[ "$number" =~ ^[0-9]+$ ]] && (( number >= 1 && number <= ${#skills[@]} )) || { echo "Invalid skill selection: $number" >&2; exit 2; }
    selected+=("${skills[$((number - 1))]}")
  done
fi

config_home="${XDG_CONFIG_HOME:-$HOME/.config}"
install_for() {
  local destination_root="$1" skill_name destination backup
  mkdir -p "$destination_root"
  for skill_name in "${selected[@]}"; do
    destination="$destination_root/$skill_name"
    if [[ -e "$destination" ]]; then
      ((force)) || { echo "Exists: $destination (rerun with --force to replace safely)" >&2; continue; }
      backup="$destination.backup.$(date +%Y%m%d%H%M%S)"
      mv "$destination" "$backup"
      echo "Backed up $destination to $backup"
    fi
    cp -R "$skills_root/$skill_name" "$destination"
    echo "Installed $skill_name -> $destination"
  done
}

case "$tool" in
  codex) install_for "${CODEX_SKILLS_DIR:-$HOME/.agents/skills}" ;;
  claude) install_for "${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}" ;;
  opencode) install_for "${OPENCODE_SKILLS_DIR:-$config_home/opencode/skill}" ;;
  all)
    install_for "${CODEX_SKILLS_DIR:-$HOME/.agents/skills}"
    install_for "${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
    install_for "${OPENCODE_SKILLS_DIR:-$config_home/opencode/skill}"
    ;;
esac
