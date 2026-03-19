#!/usr/bin/env bash
# install-agents.sh
# Installs PM Forge Copilot agents into a target project's .github/agents/ folder.
#
# Usage:
#   ./scripts/install-agents.sh                        # installs to current directory
#   ./scripts/install-agents.sh /path/to/your-project  # installs to specified project
#   ./scripts/install-agents.sh --list                 # list available agents without installing

set -euo pipefail

# ── Config ────────────────────────────────────────────────────────────────────

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
AGENTS_SOURCE="$REPO_ROOT/agents/copilot"
AGENTS_DEST_SUBDIR=".github/agents"

# ── Colors ────────────────────────────────────────────────────────────────────

GREEN="\033[0;32m"
YELLOW="\033[1;33m"
CYAN="\033[0;36m"
RED="\033[0;31m"
RESET="\033[0m"

# ── Helpers ───────────────────────────────────────────────────────────────────

info()    { echo -e "${CYAN}[info]${RESET}  $*"; }
success() { echo -e "${GREEN}[done]${RESET}  $*"; }
warn()    { echo -e "${YELLOW}[warn]${RESET}  $*"; }
error()   { echo -e "${RED}[error]${RESET} $*" >&2; }

# ── List mode ─────────────────────────────────────────────────────────────────

if [[ "${1:-}" == "--list" ]]; then
  echo ""
  echo "Available PM Forge agents:"
  echo ""
  for agent in "$AGENTS_SOURCE"/*.agent.md; do
    name="$(basename "$agent")"
    echo "  • $name"
  done
  echo ""
  exit 0
fi

# ── Resolve target project ────────────────────────────────────────────────────

TARGET_PROJECT="${1:-$PWD}"

if [[ ! -d "$TARGET_PROJECT" ]]; then
  error "Target directory does not exist: $TARGET_PROJECT"
  exit 1
fi

TARGET_PROJECT="$(cd "$TARGET_PROJECT" && pwd)"
DEST_DIR="$TARGET_PROJECT/$AGENTS_DEST_SUBDIR"

# ── Find agents ───────────────────────────────────────────────────────────────

AGENT_FILES=()
while IFS= read -r -d '' agent; do
  AGENT_FILES+=("$agent")
done < <(find "$AGENTS_SOURCE" -maxdepth 1 -name "*.agent.md" -print0 | sort -z)

if [[ ${#AGENT_FILES[@]} -eq 0 ]]; then
  error "No agent files found in $AGENTS_SOURCE"
  exit 1
fi

# ── Banner ────────────────────────────────────────────────────────────────────

echo ""
echo -e "${CYAN}PM Forge — Copilot Agent Installer${RESET}"
echo "──────────────────────────────────────"
echo -e "  Source:      $AGENTS_SOURCE"
echo -e "  Destination: $DEST_DIR"
echo -e "  Agents:      ${#AGENT_FILES[@]} found"
echo ""

# ── Create destination ────────────────────────────────────────────────────────

mkdir -p "$DEST_DIR"
info "Created $DEST_DIR"

# ── Install agents ────────────────────────────────────────────────────────────

installed=0
skipped=0

for agent in "${AGENT_FILES[@]}"; do
  filename="$(basename "$agent")"
  dest_file="$DEST_DIR/$filename"

  if [[ -f "$dest_file" ]]; then
    warn "Already exists, skipping: $filename  (delete to reinstall)"
    ((skipped++)) || true
  else
    cp "$agent" "$dest_file"
    success "Installed: $filename"
    ((installed++)) || true
  fi
done

# ── Summary ───────────────────────────────────────────────────────────────────

echo ""
echo "──────────────────────────────────────"
echo -e "  ${GREEN}Installed:${RESET} $installed agent(s)"
[[ $skipped -gt 0 ]] && echo -e "  ${YELLOW}Skipped:${RESET}   $skipped already present"
echo ""
echo -e "  Next steps:"
echo -e "  1. Open the agent files in ${CYAN}$DEST_DIR${RESET}"
echo -e "  2. Customize the project variables in each agent"
echo -e "  3. In VS Code Copilot Chat, use ${CYAN}@agent-name${RESET} to invoke"
echo ""
echo -e "  Available agents:"
for agent in "${AGENT_FILES[@]}"; do
  name="$(basename "$agent" .agent.md)"
  echo -e "    • ${CYAN}@$name${RESET}"
done
echo ""
