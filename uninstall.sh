#!/usr/bin/env bash
set -euo pipefail

skill_name="clear-wechat-data"
repo_dir="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)"
source_dir="$repo_dir/clear-wechat-data"
targets=(
  "$HOME/.agents/skills/$skill_name"
  "$HOME/.claude/skills/$skill_name"
)

had_error=0

for target in "${targets[@]}"; do
  if [[ -L "$target" ]]; then
    linked_to="$(readlink "$target")"
    if [[ "$linked_to" == "$source_dir" ]]; then
      rm -- "$target"
      printf 'REMOVED %s\n' "$target"
    else
      printf 'SKIPPED %s points to a different source: %s\n' "$target" "$linked_to" >&2
      had_error=1
    fi
  elif [[ -e "$target" ]]; then
    printf 'SKIPPED %s is not a symbolic link\n' "$target" >&2
    had_error=1
  else
    printf 'ABSENT  %s\n' "$target"
  fi
done

if [[ "$had_error" -ne 0 ]]; then
  printf '\nOnly symbolic links to this checkout are removed automatically.\n' >&2
  exit 1
fi
