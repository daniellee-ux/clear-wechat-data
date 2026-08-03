#!/usr/bin/env bash
set -euo pipefail

skill_name="clear-wechat-data"
repo_dir="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)"
source_dir="$repo_dir/clear-wechat-data"
mode="install"

if [[ "${1:-}" == "--check" ]]; then
  mode="check"
elif [[ $# -gt 0 ]]; then
  printf 'Usage: %s [--check]\n' "$0" >&2
  exit 2
fi

if [[ ! -f "$source_dir/SKILL.md" ]]; then
  printf 'Error: %s is missing. Keep install.sh beside the clear-wechat-data directory.\n' "$source_dir/SKILL.md" >&2
  exit 1
fi

targets=(
  "$HOME/.agents/skills/$skill_name"
  "$HOME/.claude/skills/$skill_name"
)

had_error=0

for target in "${targets[@]}"; do
  if [[ -L "$target" ]]; then
    linked_to="$(readlink "$target")"
    if [[ "$linked_to" == "$source_dir" ]]; then
      printf 'OK      %s -> %s\n' "$target" "$source_dir"
    else
      printf 'CONFLICT %s already links to %s\n' "$target" "$linked_to" >&2
      had_error=1
    fi
  elif [[ -e "$target" ]]; then
    printf 'CONFLICT %s already exists and is not a symbolic link\n' "$target" >&2
    had_error=1
  elif [[ "$mode" == "check" ]]; then
    printf 'MISSING %s\n' "$target" >&2
    had_error=1
  fi
done

if [[ "$had_error" -ne 0 ]]; then
  printf '\nNo existing file or directory was overwritten. Resolve the conflicts above and run the installer again.\n' >&2
  exit 1
fi

if [[ "$mode" == "install" ]]; then
  for target in "${targets[@]}"; do
    if [[ ! -L "$target" ]]; then
      mkdir -p "$(dirname -- "$target")"
      ln -s "$source_dir" "$target"
      printf 'LINKED  %s -> %s\n' "$target" "$source_dir"
    fi
  done

  printf '\nInstalled %s for compatible coding agents. Restart agents that do not reload skills automatically.\n' "$skill_name"
fi
