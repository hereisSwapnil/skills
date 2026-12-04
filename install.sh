#!/usr/bin/env bash
set -euo pipefail

# Default GitHub repository
DEFAULT_REPO="${SKILLS_REPO:-hereisSwapnil/skills}"
BRANCH="${SKILLS_BRANCH:-main}"
TARGET_DIR="${HOME}/.agents/skills"
INSTALL_ALL=false
LIST_ONLY=false
SKILLS=()

usage() {
  cat <<'EOF'
Install skills from this repository into your agent skills directory.

Usage:
  install.sh [OPTIONS] <skill-name> [<skill-name> ...]
  install.sh [OPTIONS] --all
  install.sh --list

Options:
  --all               Install all available skills
  --list              List available skills and exit
  --dir <path>        Install into a custom directory (default: ~/.agents/skills)
  --target <name>     Shortcut for common skill directories:
                        agents  -> ~/.agents/skills (default; standard across agents)
                        gemini  -> ~/.gemini/config/skills (Antigravity global)
                        project -> ./.agents/skills (current workspace)
  --repo <owner/repo> GitHub repo to fetch from (default: $SKILLS_REPO or hereisSwapnil/skills)
  --branch <name>     Git branch to fetch (default: main)
  -h, --help          Show this help message

Examples:
  # Install one skill globally
  curl -fsSL https://raw.githubusercontent.com/hereisSwapnil/skills/main/install.sh | bash -s -- mac-mole-cleanup

  # Install all skills globally
  curl -fsSL https://raw.githubusercontent.com/hereisSwapnil/skills/main/install.sh | bash -s -- --all

  # Install into current project's .agents/skills/
  curl -fsSL https://raw.githubusercontent.com/hereisSwapnil/skills/main/install.sh | bash -s -- --target project mac-mole-cleanup
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --all)
      INSTALL_ALL=true
      shift
      ;;
    --list)
      LIST_ONLY=true
      shift
      ;;
    --dir)
      TARGET_DIR="${2:?--dir requires a path}"
      shift 2
      ;;
    --target)
      case "${2:?--target requires a value}" in
        agents)  TARGET_DIR="${HOME}/.agents/skills" ;;
        gemini)  TARGET_DIR="${HOME}/.gemini/config/skills" ;;
        project) TARGET_DIR="./.agents/skills" ;;
        *)
          echo "Error: Unknown target '$2'. Use: agents, gemini, or project." >&2
          exit 1
          ;;
      esac
      shift 2
      ;;
    --repo)
      DEFAULT_REPO="${2:?--repo requires owner/repo}"
      shift 2
      ;;
    --branch)
      BRANCH="${2:?--branch requires a branch name}"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    -*)
      echo "Error: Unknown option '$1'" >&2
      usage
      exit 1
      ;;
    *)
      SKILLS+=("$1")
      shift
      ;;
  esac
done

# Determine source root: use local directory if run from inside it, otherwise fetch from GitHub
SCRIPT_DIR=""
if [[ -n "${BASH_SOURCE[0]:-}" && -f "${BASH_SOURCE[0]}" ]]; then
  SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
fi

TMP_DIR=""
cleanup() {
  if [[ -n "$TMP_DIR" && -d "$TMP_DIR" ]]; then
    rm -rf "$TMP_DIR"
  fi
}
trap cleanup EXIT

if [[ -n "$SCRIPT_DIR" ]] && compgen -G "${SCRIPT_DIR}/*/SKILL.md" >/dev/null; then
  SKILLS_SRC="$SCRIPT_DIR"
else
  TMP_DIR="$(mktemp -d)"
  echo "Fetching skills from github.com/${DEFAULT_REPO} (${BRANCH})..."
  if command -v git >/dev/null 2>&1; then
    git clone --depth 1 --branch "$BRANCH" "https://github.com/${DEFAULT_REPO}.git" "$TMP_DIR/repo" >/dev/null 2>&1
    SOURCE_ROOT="$TMP_DIR/repo"
  else
    curl -fsSL "https://github.com/${DEFAULT_REPO}/archive/refs/heads/${BRANCH}.tar.gz" | tar -xz -C "$TMP_DIR"
    SOURCE_ROOT="$(find "$TMP_DIR" -mindepth 1 -maxdepth 1 -type d | head -n 1)"
  fi

  if [[ -d "${SOURCE_ROOT}/skills" ]] && compgen -G "${SOURCE_ROOT}/skills/*/SKILL.md" >/dev/null; then
    SKILLS_SRC="${SOURCE_ROOT}/skills"
  else
    SKILLS_SRC="$SOURCE_ROOT"
  fi
fi

available_skills() {
  for dir in "$SKILLS_SRC"/*/; do
    [[ -f "${dir}SKILL.md" ]] && basename "$dir"
  done
}

if $LIST_ONLY; then
  echo "Available skills:"
  available_skills | sed 's/^/  - /'
  exit 0
fi

if $INSTALL_ALL; then
  while IFS= read -r s; do
    SKILLS+=("$s")
  done < <(available_skills)
fi

if [[ ${#SKILLS[@]} -eq 0 ]]; then
  echo "Error: Specify at least one skill name, --all, or --list." >&2
  echo ""
  usage
  exit 1
fi

mkdir -p "$TARGET_DIR"

for skill in "${SKILLS[@]}"; do
  src="${SKILLS_SRC}/${skill}"
  if [[ ! -f "${src}/SKILL.md" ]]; then
    echo "Error: Skill '${skill}' not found (missing ${skill}/SKILL.md)." >&2
    echo "Available skills:" >&2
    available_skills | sed 's/^/  - /' >&2
    exit 1
  fi

  dest="${TARGET_DIR}/${skill}"
  rm -rf "$dest"
  cp -R "$src" "$dest"
  echo "Installed '${skill}' -> ${dest}"
done

echo ""
echo "Done! Installed ${#SKILLS[@]} skill(s) into ${TARGET_DIR}."
