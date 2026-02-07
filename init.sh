#!/bin/bash

# ============================================================================
# NILA Blueprint — Init Script
# Cree ton systeme PARA + agent IA en 10 minutes
# https://github.com/barwtoski/nila-blueprint
# ============================================================================

set -e

# Couleurs
BOLD='\033[1m'
DIM='\033[2m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
CYAN='\033[0;36m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# ============================================================================
# Fonctions utilitaires
# ============================================================================

header() {
    echo ""
    echo -e "${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${BOLD}  $1${NC}"
    echo -e "${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
}

step() {
    echo -e "${CYAN}[${1}]${NC} ${BOLD}$2${NC}"
}

success() {
    echo -e "${GREEN}  ✓${NC} $1"
}

warn() {
    echo -e "${YELLOW}  !${NC} $1"
}

ask() {
    echo -e "${BOLD}  $1${NC}"
    echo -ne "${DIM}  > ${NC}"
}

ask_default() {
    echo -e "${BOLD}  $1${NC} ${DIM}(defaut: $2)${NC}"
    echo -ne "${DIM}  > ${NC}"
    read -r answer
    echo "${answer:-$2}"
}

# ============================================================================
# Verifications
# ============================================================================

header "NILA Blueprint — Configuration"

echo -e "Ce script va creer ton systeme de pilotage personnel."
echo -e "Tu auras besoin de :"
echo -e "  - Un dossier ou installer ton vault (Obsidian recommande)"
echo -e "  - Claude Code installe (optionnel, pour la session guidee)"
echo -e ""

# Verifier si on est dans le bon dossier
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [ ! -d "$SCRIPT_DIR/structure" ] || [ ! -d "$SCRIPT_DIR/templates" ]; then
    echo -e "${RED}Erreur : lance ce script depuis le dossier nila-blueprint.${NC}"
    echo -e "  cd nila-blueprint && ./init.sh"
    exit 1
fi

# ============================================================================
# Etape 1 : Identite
# ============================================================================

header "Etape 1/5 — Qui es-tu ?"

step "1.1" "Ton prenom"
ask "Comment tu t'appelles ?"
read -r USER_NAME
echo ""

step "1.2" "Nom de ton agent"
echo -e "  Ton agent IA a besoin d'un nom. C'est le copilote qui va t'aider"
echo -e "  a piloter tes projets et ta vie. Choisis un nom qui te parle."
echo -e "  ${DIM}(Exemples : NILA, ATLAS, ORION, SAGE, ou ton propre choix)${NC}"
ask "Nom de l'agent :"
read -r AGENT_NAME
AGENT_NAME="${AGENT_NAME:-PILOT}"
echo ""

step "1.3" "Ta bio en une phrase"
echo -e "  Qui es-tu ? Qu'est-ce que tu fais ? En une phrase."
echo -e "  ${DIM}(Ex: \"Entrepreneur, 35 ans, je cree une marque de vetements et je gere une equipe de 4\")${NC}"
ask "Bio :"
read -r USER_BIO
echo ""

step "1.4" "Langue de reponse"
ask "L'agent repond en quelle langue ? (francais/english)"
read -r LANGUE
LANGUE="${LANGUE:-francais}"
echo ""

TUTOIEMENT="Tutoiement"
if [ "$LANGUE" = "english" ]; then
    TUTOIEMENT="Casual tone"
fi

success "Identite configuree : $USER_NAME + agent $AGENT_NAME"

# ============================================================================
# Etape 2 : Casquettes (domaines de vie)
# ============================================================================

header "Etape 2/5 — Tes casquettes"

echo -e "  Les casquettes sont tes domaines de vie — les roles que tu tiens."
echo -e "  Par defaut, tu as une casquette ${BOLD}Identite${NC} (valeurs, elans, vision)."
echo -e ""
echo -e "  ${DIM}Exemples de casquettes :${NC}"
echo -e "  ${DIM}  - Travail / Entreprise${NC}"
echo -e "  ${DIM}  - Famille${NC}"
echo -e "  ${DIM}  - Sante / Sport${NC}"
echo -e "  ${DIM}  - Projet creatif${NC}"
echo -e "  ${DIM}  - Investissement${NC}"
echo -e "  ${DIM}  - Communaute / Association${NC}"
echo -e ""

CASQUETTES=("Identite")
CASQUETTES_DISPLAY=("0. Identite")
i=1

while true; do
    ask "Casquette #$i (ou appuie sur Entree pour terminer) :"
    read -r casquette
    [ -z "$casquette" ] && break
    CASQUETTES+=("$casquette")
    CASQUETTES_DISPLAY+=("$i. $casquette")
    ((i++))
done

echo ""
success "${#CASQUETTES[@]} casquettes configurees :"
for c in "${CASQUETTES_DISPLAY[@]}"; do
    echo -e "    - $c"
done

# ============================================================================
# Etape 3 : Projets actifs
# ============================================================================

header "Etape 3/5 — Tes projets actifs"

echo -e "  Les projets ont une deadline et une prochaine action."
echo -e "  On va en creer quelques-uns pour demarrer."
echo -e ""

PROJETS=()
j=1

while true; do
    ask "Projet #$j (ou appuie sur Entree pour terminer) :"
    read -r projet
    [ -z "$projet" ] && break
    PROJETS+=("$projet")
    ((j++))
done

echo ""
if [ ${#PROJETS[@]} -gt 0 ]; then
    success "${#PROJETS[@]} projets configures"
else
    warn "Aucun projet pour l'instant — tu pourras en ajouter plus tard"
fi

# ============================================================================
# Etape 4 : Dossier cible
# ============================================================================

header "Etape 4/5 — Ou installer le vault ?"

echo -e "  Choisis le dossier ou creer ton vault PARA."
echo -e "  Si tu utilises Obsidian, c'est ce dossier que tu ouvriras comme vault."
echo -e ""
DEFAULT_DIR="$HOME/Documents/my-para"
ask "Chemin du dossier (defaut: $DEFAULT_DIR) :"
read -r VAULT_DIR
VAULT_DIR="${VAULT_DIR:-$DEFAULT_DIR}"

# Expander le tilde
VAULT_DIR="${VAULT_DIR/#\~/$HOME}"

echo ""

# ============================================================================
# Etape 5 : Creation
# ============================================================================

header "Etape 5/5 — Construction du systeme"

# Creer le dossier cible
step "5.1" "Creation de la structure PARA"
mkdir -p "$VAULT_DIR"
cp -r "$SCRIPT_DIR/structure/"* "$VAULT_DIR/"
success "Structure PARA creee dans $VAULT_DIR"

# Creer les casquettes
step "5.2" "Creation des casquettes"
for idx in "${!CASQUETTES[@]}"; do
    casq="${CASQUETTES[$idx]}"
    dir="$VAULT_DIR/4 - CASQUETTES/$idx. $casq"
    mkdir -p "$dir"

    # Copier et personnaliser le CONTEXT.md
    sed "s/{{NOM_CASQUETTE}}/$casq/g; s/{{DATE}}/$(date +%Y-%m-%d)/g; s/{{ETAT}}//g" \
        "$SCRIPT_DIR/templates/casquette-context.md" > "$dir/CONTEXT.md"

    # Si c'est la casquette Identite, copier les templates specifiques
    if [ "$casq" = "Identite" ]; then
        YEAR=$(date +%Y)
        sed "s/{{NOM}}/$USER_NAME/g; s/{{DATE}}/$(date +%Y-%m-%d)/g" \
            "$SCRIPT_DIR/templates/roue-de-vie.md" > "$dir/roue-de-vie.md"
        sed "s/{{ANNEE}}/$YEAR/g; s/{{ELAN_ANNEE}}//g; s/{{DATE}}/$(date +%Y-%m-%d)/g" \
            "$SCRIPT_DIR/templates/elan.md" > "$dir/elan.md"
        sed "s/{{NOM_PHASE}}//g; s/{{DATE_DEBUT}}/$(date +%Y-%m-%d)/g; s/{{INTENTION}}//g; s/{{JOURNEE_TYPE}}//g; s/{{SIGNAL_FIN}}//g" \
            "$SCRIPT_DIR/templates/phase-intention.md" > "$dir/phase-intention.md"
    fi

    success "Casquette : $idx. $casq"
done

# Creer les projets
step "5.3" "Creation des projets"
for projet in "${PROJETS[@]}"; do
    dir="$VAULT_DIR/2 - PROJET/2 - Projet en cours/$projet"
    mkdir -p "$dir"
    sed "s/{{NOM_PROJET}}/$projet/g; s/{{DATE}}/$(date +%Y-%m-%d)/g; s/{{INTENTION}}//g; s/{{PROCHAINE_ACTION}}//g; s/{{DEADLINE}}//g" \
        "$SCRIPT_DIR/templates/project-intent.md" > "$dir/intent.md"
    success "Projet : $projet"
done

# Creer le cockpit
step "5.4" "Creation du cockpit"
YEAR=$(date +%Y)
WEEK=$(date +%V)

# Construire la liste de projets pour le cockpit
PROJETS_TABLE=""
for idx in "${!PROJETS[@]}"; do
    num=$((idx + 1))
    PROJETS_TABLE="${PROJETS_TABLE}| $num | ${PROJETS[$idx]} | en_cours | | | |\n"
done

# Construire la liste des casquettes pour le CLAUDE.md
CASQUETTES_MD=""
for idx in "${!CASQUETTES[@]}"; do
    CASQUETTES_MD="${CASQUETTES_MD}- \`$idx. ${CASQUETTES[$idx]}\`\n"
done

sed "s/{{NOM}}/$USER_NAME/g; \
     s/{{DATE}}/$(date +%Y-%m-%d)/g; \
     s/{{VISION_UNE_PHRASE}}//g; \
     s/{{ELAN_ANNEE}}//g; \
     s/{{PRIORITE_MOIS}}//g; \
     s/{{ANNEE}}/$YEAR/g; \
     s/{{SEMAINE_ACTUELLE}}/$WEEK/g" \
    "$SCRIPT_DIR/templates/0-COCKPIT.md" > "$VAULT_DIR/0-COCKPIT.md"

# Remplacer les projets placeholders
if [ ${#PROJETS[@]} -ge 1 ]; then
    sed -i.bak "s/{{PROJET_1}}/${PROJETS[0]:-}/g" "$VAULT_DIR/0-COCKPIT.md"
else
    sed -i.bak "s/{{PROJET_1}}//g" "$VAULT_DIR/0-COCKPIT.md"
fi
if [ ${#PROJETS[@]} -ge 2 ]; then
    sed -i.bak "s/{{PROJET_2}}/${PROJETS[1]:-}/g" "$VAULT_DIR/0-COCKPIT.md"
else
    sed -i.bak "s/{{PROJET_2}}//g" "$VAULT_DIR/0-COCKPIT.md"
fi
if [ ${#PROJETS[@]} -ge 3 ]; then
    sed -i.bak "s/{{PROJET_3}}/${PROJETS[2]:-}/g" "$VAULT_DIR/0-COCKPIT.md"
else
    sed -i.bak "s/{{PROJET_3}}//g" "$VAULT_DIR/0-COCKPIT.md"
fi
rm -f "$VAULT_DIR/0-COCKPIT.md.bak"

success "Cockpit cree"

# Creer le CLAUDE.md
step "5.5" "Configuration de l'agent $AGENT_NAME"
sed "s/{{AGENT_NAME}}/$AGENT_NAME/g; \
     s/{{USER_NAME}}/$USER_NAME/g; \
     s/{{USER_BIO}}/$USER_BIO/g; \
     s/{{LANGUE}}/$LANGUE/g; \
     s/{{TUTOIEMENT_OU_VOUVOIEMENT}}/$TUTOIEMENT/g" \
    "$SCRIPT_DIR/CLAUDE.md" > "$VAULT_DIR/CLAUDE.md"

# Remplacer la liste des casquettes
# On utilise un fichier temporaire car la liste contient des sauts de ligne
CASQUETTES_ESCAPED=$(printf '%s\n' "${CASQUETTES_DISPLAY[@]}" | sed 's/^/- `/' | sed 's/$/`/')
python3 -c "
import sys
with open('$VAULT_DIR/CLAUDE.md', 'r') as f:
    content = f.read()
casquettes = '''$CASQUETTES_ESCAPED'''
content = content.replace('{{CASQUETTES_LIST}}', casquettes)
with open('$VAULT_DIR/CLAUDE.md', 'w') as f:
    f.write(content)
" 2>/dev/null || {
    # Fallback si python3 n'est pas disponible
    sed -i.bak "s/{{CASQUETTES_LIST}}/Voir tes dossiers dans 4 - CASQUETTES/g" "$VAULT_DIR/CLAUDE.md"
    rm -f "$VAULT_DIR/CLAUDE.md.bak"
}

success "Agent $AGENT_NAME configure"

# Creer la premiere daily note
step "5.6" "Premiere daily note"
TODAY=$(date +%Y-%m-%d)
DAILY_DIR="$VAULT_DIR/0 - DAILY NOTE"
sed "s/{{DATE}}/$TODAY/g; s/{{FOCUS}}//g" \
    "$SCRIPT_DIR/templates/daily-note.md" > "$DAILY_DIR/$TODAY.md"
success "Daily note creee : $TODAY.md"

# Creer le .gitignore
step "5.7" "Configuration Git"
cat > "$VAULT_DIR/.gitignore" << 'GITIGNORE'
# Tout ignorer par defaut
*

# Sauf les fichiers markdown
!*.md

# Et les dossiers (pour que git suive l'arborescence)
!*/

# Ignorer les dossiers specifiques
.obsidian/
.trash/
node_modules/
.DS_Store
GITIGNORE

# Initialiser git
cd "$VAULT_DIR"
git init -b main > /dev/null 2>&1
git add -A > /dev/null 2>&1
git commit -m "init: PARA personnel — systeme $AGENT_NAME" > /dev/null 2>&1
success "Repo Git initialise avec premier commit"

# ============================================================================
# Resultat final
# ============================================================================

header "Systeme installe"

echo -e "  ${GREEN}Ton vault PARA est pret dans :${NC}"
echo -e "  ${BOLD}$VAULT_DIR${NC}"
echo -e ""
echo -e "  ${BOLD}Structure :${NC}"
echo -e "  ├── 0-COCKPIT.md           ${DIM}← ta source de verite${NC}"
echo -e "  ├── CLAUDE.md              ${DIM}← configuration de $AGENT_NAME${NC}"
echo -e "  ├── 0 - DAILY NOTE/        ${DIM}← une note par jour${NC}"
echo -e "  ├── 0 - WEEKLY NOTE/       ${DIM}← un bilan par semaine${NC}"
echo -e "  ├── 1 - INBOX/             ${DIM}← capture brute${NC}"
echo -e "  ├── 2 - PROJET/            ${DIM}← incubateur + projets actifs${NC}"
echo -e "  ├── 3 - AGENTS/            ${DIM}← tes agents IA${NC}"
echo -e "  ├── 4 - CASQUETTES/        ${DIM}← tes domaines de vie${NC}"
echo -e "  ├── 5 - ARCHIVES/          ${DIM}← projets termines${NC}"
echo -e "  ├── 6 - GARDEN/            ${DIM}← jardin de connaissances${NC}"
echo -e "  └── 7 - RESSOURCES/        ${DIM}← materiaux de reference${NC}"
echo -e ""

# ============================================================================
# Prochaines etapes
# ============================================================================

echo -e "  ${BOLD}Prochaines etapes :${NC}"
echo -e ""
echo -e "  ${CYAN}1.${NC} Ouvre ${BOLD}$VAULT_DIR${NC} comme vault dans Obsidian"
echo -e ""
echo -e "  ${CYAN}2.${NC} Lance Claude Code depuis ton vault :"
echo -e "     ${DIM}cd \"$VAULT_DIR\" && claude${NC}"
echo -e ""
echo -e "  ${CYAN}3.${NC} Dis a $AGENT_NAME :"
echo -e "     ${DIM}/cockpit    ${NC}${DIM}← voir l'etat global${NC}"
echo -e "     ${DIM}/daily      ${NC}${DIM}← commencer ta journee${NC}"
echo -e "     ${DIM}/weekly     ${NC}${DIM}← bilan de la semaine${NC}"
echo -e "     ${DIM}/challenge  ${NC}${DIM}← te confronter a toi-meme${NC}"
echo -e ""
echo -e "  ${CYAN}4.${NC} Remplis ton cockpit : vision, projets, finances, equipe"
echo -e ""
echo -e "  ${CYAN}5.${NC} Chaque soir, cree ta daily note du lendemain"
echo -e "     Chaque dimanche, fais ta weekly review"
echo -e ""

# Proposer de lancer Claude Code
echo -e "${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e ""

HAS_CLAUDE=false
if command -v claude &> /dev/null; then
    HAS_CLAUDE=true
fi

if [ "$HAS_CLAUDE" = true ]; then
    ask "Lancer une session $AGENT_NAME maintenant ? (o/n)"
    read -r launch
    if [ "$launch" = "o" ] || [ "$launch" = "O" ] || [ "$launch" = "oui" ] || [ "$launch" = "y" ]; then
        echo ""
        echo -e "  ${GREEN}Lancement de $AGENT_NAME...${NC}"
        echo -e "  ${DIM}Dis-lui /cockpit pour commencer a remplir ton systeme.${NC}"
        echo ""
        cd "$VAULT_DIR"
        exec claude
    fi
else
    echo -e "  ${DIM}Claude Code n'est pas installe.${NC}"
    echo -e "  ${DIM}Pour l'installer : npm install -g @anthropic-ai/claude-code${NC}"
    echo -e "  ${DIM}Puis : cd \"$VAULT_DIR\" && claude${NC}"
fi

echo ""
echo -e "  ${GREEN}C'est pret. Bon pilotage.${NC}"
echo ""
