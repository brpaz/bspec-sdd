#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../" && pwd)"
COMMANDS_SRC="$ROOT_DIR/commands"
SKILLS_SRC="$ROOT_DIR/skills"

OPENCODE_HOME="${HOME}/.config/opencode"
CLAUDE_HOME="${HOME}/.claude"
AGENTS_HOME="${HOME}/.agents"

copy_tree() {
	local src="$1"
	local dest="$2"
	local label="$3"

	if [ ! -d "$src" ]; then
		printf '  Skipping %s: source directory not found at %s\n' "$label" "$src"
		return 0
	fi

	mkdir -p "$dest"
	cp -Rf "$src"/. "$dest"/
	printf '  Copied %s -> %s\n' "$label" "$dest"
}

install_opencode() {
	printf '\nInstalling for opencode (~/.config/opencode)...\n'
	copy_tree "$COMMANDS_SRC" "$OPENCODE_HOME/commands" "commands"
	copy_tree "$SKILLS_SRC" "$OPENCODE_HOME/skills" "skills"
}

install_claude() {
	printf '\nInstalling for Claude Code (~/.claude)...\n'
	copy_tree "$COMMANDS_SRC" "$CLAUDE_HOME/commands" "commands"
	copy_tree "$SKILLS_SRC" "$CLAUDE_HOME/skills" "skills"
}

install_agents() {
	printf '\nInstalling for agents (~/.agents)...\n'
	copy_tree "$COMMANDS_SRC" "$AGENTS_HOME/commands" "commands"
	copy_tree "$SKILLS_SRC" "$AGENTS_HOME/skills" "skills"
}

prompt_target() {
	printf 'Select install target:\n'
	printf '  1. opencode  (~/.config/opencode)\n'
	printf '  2. claude    (~/.claude)\n'
	printf '  3. agents    (~/.agents)\n'
	printf '  4. all       (all three)\n'
	printf '> '
	read -r choice

	case "$choice" in
	1 | opencode | open-code)
		TARGET="opencode"
		;;
	2 | claude | "claude code" | claude-code)
		TARGET="claude"
		;;
	3 | agents | agent)
		TARGET="agents"
		;;
	4 | all | both)
		TARGET="all"
		;;
	*)
		printf 'Invalid selection: %s\n' "$choice" >&2
		exit 1
		;;
	esac
}

TARGET="${1:-}"

case "$TARGET" in
"")
	prompt_target
	;;
opencode | open-code)
	TARGET="opencode"
	;;
claude | "claude code" | claude-code)
	TARGET="claude"
	;;
agents | agent)
	TARGET="agents"
	;;
all | both)
	TARGET="all"
	;;
*)
	printf 'Unknown target: %s\n' "$TARGET" >&2
	printf 'Use one of: opencode, claude, agents, all\n' >&2
	exit 1
	;;
esac

case "$TARGET" in
opencode)
	install_opencode
	;;
claude)
	install_claude
	;;
agents)
	install_agents
	;;
all)
	install_opencode
	install_claude
	install_agents
	;;
esac

printf '\nInstall complete.\n'
