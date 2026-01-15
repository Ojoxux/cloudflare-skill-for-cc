#!/usr/bin/env bash
set -euo pipefail

REPO_URL="https://github.com/Ojoxux/cloudflare-skill-for-cc.git"
SKILL_NAME="cloudflare"

usage() {
  cat <<EOF
Usage: $0 [OPTIONS]

Install the Cloudflare skill for Claude Code.

Options:
  -g, --global    Install to personal skills (~/.claude/skills/)
  -l, --local     Install to project (.claude/skills/) [default]
  -h, --help      Show this help message

Recommended: Use plugin install instead:
  /plugin marketplace add Ojoxux/cloudflare-skill-for-cc
  /plugin install cloudflare-skill@cloudflare-skill-for-cc

Examples:
  # Project-level (available to anyone who clones this repo)
  curl -fsSL https://raw.githubusercontent.com/Ojoxux/cloudflare-skill-for-cc/main/install.sh | bash

  # Personal (available in all your projects)
  curl -fsSL https://raw.githubusercontent.com/Ojoxux/cloudflare-skill-for-cc/main/install.sh | bash -s -- --global
EOF
}

main() {
  local install_type="local"

  while [[ $# -gt 0 ]]; do
    case "$1" in
      -g|--global) install_type="global"; shift ;;
      -l|--local) install_type="local"; shift ;;
      -h|--help) usage; exit 0 ;;
      *) echo "Unknown option: $1"; usage; exit 1 ;;
    esac
  done

  local target_dir
  if [[ "$install_type" == "global" ]]; then
    target_dir="${HOME}/.claude/skills"
  else
    target_dir=".claude/skills"
  fi

  local skill_path="${target_dir}/${SKILL_NAME}"

  echo "Installing ${SKILL_NAME} skill (${install_type})..."

  # Create temp directory
  local tmp_dir
  tmp_dir=$(mktemp -d)
  trap 'rm -rf "$tmp_dir"' EXIT

  # Clone repo
  echo "Fetching skill..."
  git clone --depth 1 --quiet "$REPO_URL" "$tmp_dir"

  # Create target directory
  mkdir -p "$target_dir"

  # Remove existing installation if present
  if [[ -d "$skill_path" ]]; then
    echo "Updating existing installation..."
    rm -rf "$skill_path"
  fi

  # Copy skill
  cp -r "${tmp_dir}/skills/${SKILL_NAME}" "$skill_path"

  echo "Installed to: ${skill_path}"
  echo "Done."
  echo ""
  echo "Tip: You can also install via plugin:"
  echo "  /plugin marketplace add Ojoxux/cloudflare-skill-for-cc"
  echo "  /plugin install cloudflare-skill@cloudflare-skill-for-cc"
}

main "$@"
