#!/bin/bash

# ============================================================================
# NILA Blueprint — Init Script
# Creates your life operating system and launches your AI copilot
# https://github.com/barwtoski/nila-blueprint
# ============================================================================

set -e

# Colors
BOLD='\033[1m'
DIM='\033[2m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
CYAN='\033[0;36m'
RED='\033[0;31m'
NC='\033[0m'

header() {
    echo ""
    echo -e "${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${BOLD}  $1${NC}"
    echo -e "${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
}

success() {
    echo -e "${GREEN}  ✓${NC} $1"
}

ask() {
    echo -e "${BOLD}  $1${NC}"
    echo -ne "${DIM}  > ${NC}"
}

# ============================================================================
# Verify we're in the right directory
# ============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [ ! -d "$SCRIPT_DIR/structure" ] || [ ! -d "$SCRIPT_DIR/templates" ]; then
    echo -e "${RED}Error: run this script from the nila-blueprint folder.${NC}"
    echo -e "  cd nila-blueprint && ./init.sh"
    exit 1
fi

# ============================================================================
# Welcome
# ============================================================================

header "NILA Blueprint — Your life operating system"

echo -e "  This script creates your personal PARA vault and launches"
echo -e "  your AI copilot for your first guided session."
echo -e ""
echo -e "  ${BOLD}The AI will guide everything from there — in voice.${NC}"
echo -e "  This script just sets up the folder structure."
echo -e ""
echo -e "  You'll need:"
echo -e "  - A folder to install your vault (Obsidian recommended)"
echo -e "  - Claude Code or OpenCode installed (for the guided session)"
echo -e ""

# ============================================================================
# Two questions — that's it
# ============================================================================

header "Setup"

ask "Your first name:"
read -r USER_NAME
echo ""

ask "Name your AI copilot (default: PILOT):"
read -r AGENT_NAME
AGENT_NAME="${AGENT_NAME:-PILOT}"
echo ""

DEFAULT_DIR="$HOME/Documents/my-vault"
ask "Where to create the vault? (default: $DEFAULT_DIR):"
read -r VAULT_DIR
VAULT_DIR="${VAULT_DIR:-$DEFAULT_DIR}"
VAULT_DIR="${VAULT_DIR/#\~/$HOME}"
echo ""

# ============================================================================
# Build the vault
# ============================================================================

header "Building your system"

# 1. Copy PARA structure
echo -e "  ${CYAN}[1/5]${NC} ${BOLD}Creating PARA structure${NC}"
mkdir -p "$VAULT_DIR"
cp -r "$SCRIPT_DIR/structure/"* "$VAULT_DIR/"
success "PARA structure created"

# 2. Copy templates
echo -e "  ${CYAN}[2/5]${NC} ${BOLD}Copying templates${NC}"
mkdir -p "$VAULT_DIR/templates"
cp "$SCRIPT_DIR/templates/"* "$VAULT_DIR/templates/"
success "Templates ready"

# 3. Generate CLAUDE.md
echo -e "  ${CYAN}[3/5]${NC} ${BOLD}Configuring $AGENT_NAME${NC}"
sed "s/\[AGENT NAME\]/$AGENT_NAME/g; s/\[YOUR NAME\]/$USER_NAME/g" \
    "$SCRIPT_DIR/CLAUDE.md" > "$VAULT_DIR/CLAUDE.md"
success "CLAUDE.md configured for $AGENT_NAME"

# 4. Copy onboarding prompt
echo -e "  ${CYAN}[4/5]${NC} ${BOLD}Preparing onboarding session${NC}"
sed "s/\[AGENT NAME\]/$AGENT_NAME/g; s/\[YOUR NAME\]/$USER_NAME/g" \
    "$SCRIPT_DIR/ONBOARDING-PROMPT.md" > "$VAULT_DIR/.onboarding-prompt.md"
success "Onboarding prompt ready"

# 5. Init git
echo -e "  ${CYAN}[5/5]${NC} ${BOLD}Initializing git${NC}"
cat > "$VAULT_DIR/.gitignore" << 'GITIGNORE'
*
!*.md
!*/
.obsidian/
.trash/
node_modules/
.DS_Store
templates/
GITIGNORE

cd "$VAULT_DIR"
git init -b main > /dev/null 2>&1
git add -A > /dev/null 2>&1
git commit -m "init: personal PARA — $AGENT_NAME system" > /dev/null 2>&1
success "Git repo initialized"

# ============================================================================
# Summary
# ============================================================================

header "System ready"

echo -e "  ${GREEN}Your vault is at:${NC} ${BOLD}$VAULT_DIR${NC}"
echo -e ""
echo -e "  ${BOLD}Structure:${NC}"
echo -e "  ├── CLAUDE.md              ${DIM}← $AGENT_NAME's brain${NC}"
echo -e "  ├── 0-COCKPIT.md           ${DIM}← your command center (to be filled)${NC}"
echo -e "  ├── 0 - DAILY NOTE/        ${DIM}← one note per day${NC}"
echo -e "  ├── 0 - WEEKLY NOTE/       ${DIM}← one review per week${NC}"
echo -e "  ├── 1 - INBOX/             ${DIM}← raw capture${NC}"
echo -e "  ├── 2 - PROJET/            ${DIM}← incubator + active projects${NC}"
echo -e "  ├── 3 - AGENTS/            ${DIM}← your AI agents${NC}"
echo -e "  ├── 4 - CASQUETTES/        ${DIM}← your life domains${NC}"
echo -e "  ├── 5 - ARCHIVES/          ${DIM}← finished projects${NC}"
echo -e "  ├── 6 - GARDEN/            ${DIM}← knowledge garden${NC}"
echo -e "  └── 7 - RESSOURCES/        ${DIM}← reference materials${NC}"
echo -e ""

# ============================================================================
# Detect and launch AI
# ============================================================================

HAS_CLAUDE=false
HAS_OPENCODE=false

command -v claude &> /dev/null && HAS_CLAUDE=true
command -v opencode &> /dev/null && HAS_OPENCODE=true

if [ "$HAS_OPENCODE" = true ]; then
    echo -e "  ${GREEN}OpenCode detected.${NC}"
    ask "Launch your first session with $AGENT_NAME? (y/n)"
    read -r launch
    if [ "$launch" = "y" ] || [ "$launch" = "Y" ] || [ "$launch" = "yes" ] || [ "$launch" = "o" ] || [ "$launch" = "oui" ]; then
        echo ""
        echo -e "  ${GREEN}Launching $AGENT_NAME...${NC}"
        echo -e "  ${DIM}Speak out loud. Don't type. That's where clarity comes from.${NC}"
        echo ""
        cd "$VAULT_DIR"
        exec opencode -m anthropic/claude-sonnet-4-5 --prompt "Read the file .onboarding-prompt.md and follow the instructions for the first session with $USER_NAME. Start by introducing yourself as $AGENT_NAME and reading the CLAUDE.md."
    fi
elif [ "$HAS_CLAUDE" = true ]; then
    echo -e "  ${GREEN}Claude Code detected.${NC}"
    ask "Launch your first session with $AGENT_NAME? (y/n)"
    read -r launch
    if [ "$launch" = "y" ] || [ "$launch" = "Y" ] || [ "$launch" = "yes" ] || [ "$launch" = "o" ] || [ "$launch" = "oui" ]; then
        echo ""
        echo -e "  ${GREEN}Launching $AGENT_NAME...${NC}"
        echo -e "  ${DIM}Speak out loud. Don't type. That's where clarity comes from.${NC}"
        echo ""
        cd "$VAULT_DIR"
        exec claude --prompt "Read the file .onboarding-prompt.md and follow the instructions for the first session with $USER_NAME. Start by introducing yourself as $AGENT_NAME and reading the CLAUDE.md."
    fi
else
    echo -e "  ${YELLOW}No AI tool detected.${NC}"
    echo -e ""
    echo -e "  ${BOLD}To launch your first session, install one of these:${NC}"
    echo -e ""
    echo -e "  ${CYAN}Option A — OpenCode (recommended, open source)${NC}"
    echo -e "    Mac:     brew install anomalyco/tap/opencode"
    echo -e "    Windows: scoop install opencode"
    echo -e "    Or download the Desktop App: https://opencode.ai/download"
    echo -e ""
    echo -e "  ${CYAN}Option B — Claude Code${NC}"
    echo -e "    Mac/Linux: curl -fsSL https://claude.ai/install.sh | bash"
    echo -e "    Windows:   irm https://claude.ai/install.ps1 | iex"
    echo -e ""
    echo -e "  Then run: ${DIM}cd \"$VAULT_DIR\"${NC}"
    echo -e "  And:      ${DIM}opencode${NC} or ${DIM}claude${NC}"
    echo -e "  Say:      ${DIM}\"Read .onboarding-prompt.md and guide me\"${NC}"
    echo -e ""
    echo -e "  ${BOLD}Or use the Desktop App:${NC}"
    echo -e "  Open Claude Desktop or OpenCode Desktop,"
    echo -e "  select ${BOLD}$VAULT_DIR${NC} as your project folder,"
    echo -e "  and paste the content of ${BOLD}ONBOARDING-PROMPT.md${NC}"
    echo -e "  into your first conversation."
fi

echo ""
echo -e "  ${BOLD}Next step:${NC} Open ${BOLD}$VAULT_DIR${NC} as a vault in Obsidian"
echo -e ""
echo -e "  ${GREEN}The AI structures. You pilot. Let's go.${NC}"
echo ""
