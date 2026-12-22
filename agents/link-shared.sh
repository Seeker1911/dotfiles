#!/bin/bash
set -euo pipefail

root="$(cd "$(dirname "$0")" && pwd -P)"
backup=""
link_file() {
    local source="$1" target="$2" saved
    [[ -e "$source" ]] || { echo "Missing $source" >&2; exit 1; }
    if [[ -L "$target" && "$target" -ef "$source" ]]; then
        return
    fi
    mkdir -p "$(dirname "$target")"
    if [[ -e "$target" || -L "$target" ]]; then
        if [[ -z "$backup" ]]; then
            mkdir -p "$HOME/.dotfiles_old"
            backup="$(mktemp -d "$HOME/.dotfiles_old/agents.XXXXXXXX")"
            echo "Backing up existing files to $backup"
        fi
        saved="$backup/${target#"$HOME"/}"
        mkdir -p "$(dirname "$saved")"
        mv "$target" "$saved"
    fi
    ln -s "$source" "$target"
}

link_file "$root/codex/config.toml" "$HOME/.codex/config.toml"
link_file "$root/CLAUDE.md" "$HOME/.codex/AGENTS.md"
link_file "$root/codex/hooks.json" "$HOME/.codex/hooks.json"
link_file "$root/codex/herdr-agent-state.sh" "$HOME/.codex/herdr-agent-state.sh"

link_skills() {
    local skill
    for skill in "$1"/*; do
        [[ -f "$skill/SKILL.md" ]] || continue
        link_file "$skill" "$2/.claude/skills/${skill##*/}"
        link_file "$skill" "$2/.agents/skills/${skill##*/}"
    done
}

link_skills "$root/skills" "$HOME"

project_skill_bundles="
svelte:$HOME/code/precision-rifle-simulator
svelte:$HOME/code/loadDB/precision-rifle-ballistics
trading:$HOME/code/trade
"

while IFS=: read -r bundle project; do
    [[ -n "$bundle" && -d "$project" ]] || continue
    link_skills "$root/project-skills/$bundle" "$project"
done <<< "$project_skill_bundles"
