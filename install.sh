#!/usr/bin/env bash
# Adds the `copiskills` alias to ~/.zshrc. It starts Copilot CLI with all skills in this repo loaded.
set -euo pipefail

skills_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/skills"
zshrc="${ZDOTDIR:-$HOME}/.zshrc"

if [ -f "$zshrc" ] && grep -q "alias copiskills=" "$zshrc"; then
  echo "copiskills alias already exists in $zshrc"
  exit 0
fi

cat >>"$zshrc" <<EOF

# ai-skills: start Copilot CLI with all skills from $skills_dir
alias copiskills='COPILOT_SKILLS_DIRS="$skills_dir" copilot'
EOF

echo "Added copiskills alias to $zshrc. Run: source $zshrc"
