#!/bin/bash

# ============================================================================
# NILA Blueprint — Init Script
# Cree ton systeme de pilotage personnel en partant de toi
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

# ============================================================================
# Verifications
# ============================================================================

header "NILA Blueprint — Ton systeme de pilotage"

echo -e "  Ce script va creer ton systeme de pilotage personnel."
echo -e ""
echo -e "  ${BOLD}Un conseil : reponds a voix haute.${NC}"
echo -e "  Parle, ne tape pas. Le flou dans ta tete deviendra"
echo -e "  de la clarte dans le systeme."
echo -e ""
echo -e "  L'IA est la pour structurer — mais c'est toi qui pilotes."
echo -e ""
echo -e "  Tu auras besoin de :"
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
# Etape 1/7 : Identite
# ============================================================================

header "Etape 1/7 — Qui es-tu ?"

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
# Etape 2/7 : Ce qui te pese
# ============================================================================

header "Etape 2/7 — Ce qui te pese"

echo -e "  Avant de construire un systeme, il faut comprendre ce qu'il doit resoudre."
echo -e "  Sois honnete. C'est entre toi et ton futur agent."
echo -e ""

step "2.1" "Tes frustrations"
echo -e "  Qu'est-ce qui t'empeche de dormir la nuit ?"
echo -e "  Qu'est-ce qui te pese en ce moment ?"
echo -e "  ${DIM}(Parle librement — une phrase ou un paragraphe)${NC}"
ask "Ce qui te pese :"
read -r FRUSTRATIONS
echo ""

step "2.2" "Le probleme principal"
echo -e "  Si tu pouvais resoudre UN seul probleme dans ta vie"
echo -e "  la maintenant, ce serait quoi ?"
ask "Le probleme #1 :"
read -r PROBLEME_PRINCIPAL
echo ""

step "2.3" "Ce que tu as deja essaye"
echo -e "  Qu'est-ce que tu as deja essaye pour t'organiser ?"
echo -e "  ${DIM}(Notion, Todoist, Google Keep, papier, rien...)${NC}"
ask "Deja essaye :"
read -r DEJA_ESSAYE
echo ""

success "Frustrations capturees. Le systeme va adresser ca."

# ============================================================================
# Etape 3/7 : Ce qui te tire en avant
# ============================================================================

header "Etape 3/7 — Ce qui te tire en avant"

echo -e "  Les elans, c'est ce qui te donne de l'energie."
echo -e "  Pas des objectifs — des forces de vie. Ce qui te TIRE, pas ce qu'il FAUT."
echo -e ""

step "3.1" "Ton elan actuel"
echo -e "  Qu'est-ce qui te fait vibrer en ce moment ?"
echo -e "  C'est quoi ton elan la ?"
echo -e "  ${DIM}(Ex: \"Creer quelque chose de beau\", \"Prendre de la hauteur\", \"Simplifier ma vie\")${NC}"
ask "Elan actuel :"
read -r ELAN_ACTUEL
echo ""

step "3.2" "Ta journee ideale"
echo -e "  Si tu avais une journee parfaite dans 6 mois,"
echo -e "  elle ressemblerait a quoi ?"
echo -e "  ${DIM}(Matin, apres-midi, soir — ce que tu ferais, ou, avec qui)${NC}"
ask "Journee ideale :"
read -r JOURNEE_IDEALE
echo ""

step "3.3" "Le mot de l'annee"
echo -e "  Si tu devais choisir UN mot pour ton annee, ce serait quoi ?"
echo -e "  ${DIM}(Ex: \"Clarte\", \"Liberte\", \"Construction\", \"Ordre\", \"Courage\")${NC}"
ask "Mot de l'annee :"
read -r MOT_ANNEE
echo ""

success "Elans captures : \"$ELAN_ACTUEL\" — Mot de l'annee : \"$MOT_ANNEE\""

# ============================================================================
# Etape 4/7 : Ou tu vas
# ============================================================================

header "Etape 4/7 — Ou tu vas"

echo -e "  La vision donne un cap. Pas un plan rigide — une etoile polaire."
echo -e "  Tu ne marcheras pas en ligne droite. Mais tu ne perdras pas le nord."
echo -e ""

step "4.1" "Vision a 3 ans"
echo -e "  Ou tu te vois dans 3 ans ?"
echo -e "  ${DIM}(Pas besoin d'etre precis — l'image compte plus que les details)${NC}"
ask "Dans 3 ans :"
read -r VISION_3ANS
echo ""

step "4.2" "Le gros projet"
echo -e "  C'est quoi le gros projet qui est devant toi ?"
echo -e "  Celui qui t'occupe le plus, pour le meilleur ou le pire."
ask "Le gros projet :"
read -r PROJET_PRINCIPAL
echo ""

success "Vision posee. Le systeme va supporter cette direction."

# ============================================================================
# Etape 5/7 : Casquettes (domaines de vie)
# ============================================================================

header "Etape 5/7 — Tes casquettes"

echo -e "  Les casquettes sont tes domaines de vie — les roles que tu tiens."
echo -e "  Par defaut, tu as une casquette ${BOLD}Identite${NC} (valeurs, elans, vision)."
echo -e ""
echo -e "  A partir de ce que tu viens de me dire, tes casquettes pourraient etre :"
echo -e ""

# Suggestions basees sur le contexte
if [ -n "$PROJET_PRINCIPAL" ]; then
    echo -e "    ${CYAN}→${NC} Un domaine lie a \"$PROJET_PRINCIPAL\""
fi
echo -e "    ${CYAN}→${NC} Famille / Vie perso (si ca fait partie de ta vie)"
echo -e "    ${CYAN}→${NC} Finances / Investissement (si c'est un enjeu)"
echo -e "    ${CYAN}→${NC} Sante / Corps (souvent oublie, souvent important)"
echo -e ""
echo -e "  ${DIM}Ajoute tes casquettes une par une. Appuie sur Entree pour terminer.${NC}"
echo -e ""

CASQUETTES=("Identite")
CASQUETTES_DISPLAY=("0. Identite")
i=1

while true; do
    ask "Casquette #$i (Entree pour terminer) :"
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
# Etape 6/7 : Projets actifs
# ============================================================================

header "Etape 6/7 — Tes projets actifs"

echo -e "  Les projets ont une deadline et une prochaine action."
echo -e "  On va en creer quelques-uns pour demarrer."
echo -e ""

PROJETS=()

# Ajouter le projet principal automatiquement s'il existe
if [ -n "$PROJET_PRINCIPAL" ]; then
    PROJETS+=("$PROJET_PRINCIPAL")
    success "Projet principal ajoute : $PROJET_PRINCIPAL"
    echo ""
fi

j=$((${#PROJETS[@]} + 1))

while true; do
    ask "Projet #$j (Entree pour terminer) :"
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
# Etape 7/7 : Construction du systeme
# ============================================================================

header "Etape 7/7 — Ou installer le vault ?"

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

header "Construction du systeme"

# Creer le dossier cible
step "7.1" "Creation de la structure PARA"
mkdir -p "$VAULT_DIR"
cp -r "$SCRIPT_DIR/structure/"* "$VAULT_DIR/"
success "Structure PARA creee dans $VAULT_DIR"

# Creer les casquettes
step "7.2" "Creation des casquettes"
for idx in "${!CASQUETTES[@]}"; do
    casq="${CASQUETTES[$idx]}"
    dir="$VAULT_DIR/4 - CASQUETTES/$idx. $casq"
    mkdir -p "$dir"

    # Copier et personnaliser le CONTEXT.md
    sed "s/{{NOM_CASQUETTE}}/$casq/g; s/{{DATE}}/$(date +%Y-%m-%d)/g; s/{{ETAT}}//g" \
        "$SCRIPT_DIR/templates/casquette-context.md" > "$dir/CONTEXT.md"

    # Si c'est la casquette Identite, copier les templates specifiques PRE-REMPLIS
    if [ "$casq" = "Identite" ]; then
        YEAR=$(date +%Y)

        # Roue de vie
        sed "s/{{NOM}}/$USER_NAME/g; s/{{DATE}}/$(date +%Y-%m-%d)/g" \
            "$SCRIPT_DIR/templates/roue-de-vie.md" > "$dir/roue-de-vie.md"

        # Elan — pre-rempli avec les reponses
        sed "s/{{ANNEE}}/$YEAR/g; s/{{DATE}}/$(date +%Y-%m-%d)/g" \
            "$SCRIPT_DIR/templates/elan.md" > "$dir/elan.md"
        # Injecter le mot de l'annee et l'elan actuel
        python3 -c "
with open('$dir/elan.md', 'r') as f:
    content = f.read()
content = content.replace('{{ELAN_ANNEE}}', '''$MOT_ANNEE''')
# Ajouter l'elan actuel dans la liste
content = content.replace('1. \n2. \n3. ', '1. $ELAN_ACTUEL\n2. \n3. ')
# Ajouter l'historique
content = content.replace('> Ce que tu ressens.', '''> $ELAN_ACTUEL
> Frustration principale : $PROBLEME_PRINCIPAL
> Journee ideale dans 6 mois : $JOURNEE_IDEALE''')
with open('$dir/elan.md', 'w') as f:
    f.write(content)
" 2>/dev/null || true

        # Phase — pre-remplie avec la vision
        sed "s/{{NOM_PHASE}}//g; s/{{DATE_DEBUT}}/$(date +%Y-%m-%d)/g; s/{{SIGNAL_FIN}}//g" \
            "$SCRIPT_DIR/templates/phase-intention.md" > "$dir/phase-intention.md"
        python3 -c "
with open('$dir/phase-intention.md', 'r') as f:
    content = f.read()
content = content.replace('{{INTENTION}}', '''Vision a 3 ans : $VISION_3ANS''')
content = content.replace('{{JOURNEE_TYPE}}', '''Journee ideale : $JOURNEE_IDEALE''')
with open('$dir/phase-intention.md', 'w') as f:
    f.write(content)
" 2>/dev/null || true
    fi

    success "Casquette : $idx. $casq"
done

# Creer les projets
step "7.3" "Creation des projets"
for projet in "${PROJETS[@]}"; do
    dir="$VAULT_DIR/2 - PROJET/2 - Projet en cours/$projet"
    mkdir -p "$dir"
    sed "s/{{NOM_PROJET}}/$projet/g; s/{{DATE}}/$(date +%Y-%m-%d)/g; s/{{INTENTION}}//g; s/{{PROCHAINE_ACTION}}//g; s/{{DEADLINE}}//g" \
        "$SCRIPT_DIR/templates/project-intent.md" > "$dir/intent.md"
    success "Projet : $projet"
done

# Creer le cockpit — pre-rempli
step "7.4" "Creation du cockpit"
YEAR=$(date +%Y)
WEEK=$(date +%V)

sed "s/{{NOM}}/$USER_NAME/g; \
     s/{{DATE}}/$(date +%Y-%m-%d)/g; \
     s/{{ANNEE}}/$YEAR/g; \
     s/{{SEMAINE_ACTUELLE}}/$WEEK/g" \
    "$SCRIPT_DIR/templates/0-COCKPIT.md" > "$VAULT_DIR/0-COCKPIT.md"

# Pre-remplir avec les reponses de l'utilisateur
python3 -c "
with open('$VAULT_DIR/0-COCKPIT.md', 'r') as f:
    content = f.read()
content = content.replace('{{VISION_UNE_PHRASE}}', '''$VISION_3ANS''')
content = content.replace('{{ELAN_ANNEE}}', '''$MOT_ANNEE''')
content = content.replace('{{PRIORITE_MOIS}}', '''$PROBLEME_PRINCIPAL''')
# Projets
projets = '''${PROJETS[@]}'''.split()
for i, p in enumerate(['{{PROJET_1}}', '{{PROJET_2}}', '{{PROJET_3}}']):
    if i < len(projets):
        content = content.replace(p, projets[i])
    else:
        content = content.replace(p, '')
with open('$VAULT_DIR/0-COCKPIT.md', 'w') as f:
    f.write(content)
" 2>/dev/null || {
    # Fallback sans python3
    sed -i.bak "s/{{VISION_UNE_PHRASE}}//g; s/{{ELAN_ANNEE}}/$MOT_ANNEE/g; s/{{PRIORITE_MOIS}}//g; s/{{PROJET_1}}//g; s/{{PROJET_2}}//g; s/{{PROJET_3}}//g" "$VAULT_DIR/0-COCKPIT.md"
    rm -f "$VAULT_DIR/0-COCKPIT.md.bak"
}

success "Cockpit cree — pre-rempli avec ta vision et tes elans"

# Creer le CLAUDE.md
step "7.5" "Configuration de l'agent $AGENT_NAME"
sed "s/{{AGENT_NAME}}/$AGENT_NAME/g; \
     s/{{USER_NAME}}/$USER_NAME/g; \
     s/{{USER_BIO}}/$USER_BIO/g; \
     s/{{LANGUE}}/$LANGUE/g; \
     s/{{TUTOIEMENT_OU_VOUVOIEMENT}}/$TUTOIEMENT/g" \
    "$SCRIPT_DIR/CLAUDE.md" > "$VAULT_DIR/CLAUDE.md"

# Remplacer la liste des casquettes
CASQUETTES_ESCAPED=$(printf '%s\n' "${CASQUETTES_DISPLAY[@]}" | sed 's/^/- `/' | sed 's/$/`/')
python3 -c "
with open('$VAULT_DIR/CLAUDE.md', 'r') as f:
    content = f.read()
casquettes = '''$CASQUETTES_ESCAPED'''
content = content.replace('{{CASQUETTES_LIST}}', casquettes)
with open('$VAULT_DIR/CLAUDE.md', 'w') as f:
    f.write(content)
" 2>/dev/null || {
    sed -i.bak "s/{{CASQUETTES_LIST}}/Voir tes dossiers dans 4 - CASQUETTES/g" "$VAULT_DIR/CLAUDE.md"
    rm -f "$VAULT_DIR/CLAUDE.md.bak"
}

success "Agent $AGENT_NAME configure"

# Creer la premiere daily note
step "7.6" "Premiere daily note"
TODAY=$(date +%Y-%m-%d)
DAILY_DIR="$VAULT_DIR/0 - DAILY NOTE"
sed "s/{{DATE}}/$TODAY/g; s/{{FOCUS}}//g" \
    "$SCRIPT_DIR/templates/daily-note.md" > "$DAILY_DIR/$TODAY.md"
success "Daily note creee : $TODAY.md"

# Creer le fichier d'onboarding pour la premiere session Claude Code
step "7.7" "Preparation de la session guidee"
cat > "$VAULT_DIR/.onboarding-prompt.md" << ONBOARDING
# Session d'onboarding — $AGENT_NAME pour $USER_NAME

## Ce que $USER_NAME a partage pendant l'installation

### Ce qui le/la pese
$FRUSTRATIONS

### Le probleme principal
$PROBLEME_PRINCIPAL

### Ce qui a deja ete essaye
$DEJA_ESSAYE

### Elan actuel
$ELAN_ACTUEL

### Journee ideale dans 6 mois
$JOURNEE_IDEALE

### Mot de l'annee
$MOT_ANNEE

### Vision a 3 ans
$VISION_3ANS

### Le gros projet
$PROJET_PRINCIPAL

## Ta mission pour cette premiere session

IMPORTANT : Encourage $USER_NAME a parler en vocal plutot qu'a taper.
Le vocal fait emerger les idees floues que l'ecriture censure.
Ton role est de structurer ce qui sort — pas de decider a la place de $USER_NAME.
$USER_NAME est aux commandes. Tu fais emerger l'ordre et la clarte.

1. Lis le CLAUDE.md et le cockpit. Presente-toi.
2. Aide $USER_NAME a remplir sa roue de vie (9 dimensions, note /10 chacune). Pose des questions, challenge les notes, sois direct.
3. Ecris ensemble la phase de vie actuelle — a partir de la vision et des frustrations partagees ci-dessus.
4. Fais un premier /cockpit pour voir l'etat du systeme.
5. Definis le focus de demain — une seule chose.
6. Termine par : "C'est quoi ton elan la ?"
ONBOARDING

success "Prompt d'onboarding cree pour la premiere session"

# Creer le .gitignore
step "7.8" "Configuration Git"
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
echo -e "  ${BOLD}Ce que le systeme a capture :${NC}"
echo -e "    Frustration principale : ${DIM}$PROBLEME_PRINCIPAL${NC}"
echo -e "    Elan actuel :            ${DIM}$ELAN_ACTUEL${NC}"
echo -e "    Mot de l'annee :         ${DIM}$MOT_ANNEE${NC}"
echo -e "    Vision 3 ans :           ${DIM}$VISION_3ANS${NC}"
echo -e ""
echo -e "  ${BOLD}Structure :${NC}"
echo -e "  ├── 0-COCKPIT.md           ${DIM}← source de verite (pre-rempli)${NC}"
echo -e "  ├── CLAUDE.md              ${DIM}← configuration de $AGENT_NAME${NC}"
echo -e "  ├── 0 - DAILY NOTE/        ${DIM}← une note par jour${NC}"
echo -e "  ├── 0 - WEEKLY NOTE/       ${DIM}← un bilan par semaine${NC}"
echo -e "  ├── 1 - INBOX/             ${DIM}← capture brute${NC}"
echo -e "  ├── 2 - PROJET/            ${DIM}← incubateur + projets actifs${NC}"
echo -e "  ├── 3 - AGENTS/            ${DIM}← tes agents IA${NC}"
echo -e "  ├── 4 - CASQUETTES/        ${DIM}← tes domaines de vie (avec elans + roue de vie)${NC}"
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
echo -e "  ${CYAN}3.${NC} Ta premiere session guidee va :"
echo -e "     - Remplir ta roue de vie (9 dimensions /10)"
echo -e "     - Ecrire ta phase de vie actuelle"
echo -e "     - Faire ton premier /cockpit"
echo -e "     - Definir le focus de demain"
echo -e ""
echo -e "  ${CYAN}4.${NC} Ensuite, chaque jour :"
echo -e "     ${DIM}/daily      ${NC}${DIM}← commencer ta journee (un seul focus)${NC}"
echo -e "     ${DIM}/decharge   ${NC}${DIM}← vider ta tete en vocal${NC}"
echo -e "     ${DIM}/challenge  ${NC}${DIM}← te confronter a toi-meme${NC}"
echo -e ""
echo -e "  ${CYAN}5.${NC} Chaque dimanche :"
echo -e "     ${DIM}/weekly     ${NC}${DIM}← bilan + mise a jour des elans${NC}"
echo -e ""
echo -e "  ${BOLD}Rappel : parle en vocal. C'est la que la clarte emerge.${NC}"
echo -e ""

# Proposer de lancer Claude Code
echo -e "${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e ""

HAS_CLAUDE=false
if command -v claude &> /dev/null; then
    HAS_CLAUDE=true
fi

if [ "$HAS_CLAUDE" = true ]; then
    ask "Lancer ta premiere session $AGENT_NAME maintenant ? (o/n)"
    read -r launch
    if [ "$launch" = "o" ] || [ "$launch" = "O" ] || [ "$launch" = "oui" ] || [ "$launch" = "y" ]; then
        echo ""
        echo -e "  ${GREEN}Lancement de $AGENT_NAME...${NC}"
        echo -e "  ${DIM}$AGENT_NAME va lire ton profil et te guider pour ta premiere session.${NC}"
        echo -e "  ${DIM}Parle-lui en vocal. Dis ce qui te vient.${NC}"
        echo ""
        cd "$VAULT_DIR"
        # Lancer Claude Code avec le prompt d'onboarding
        exec claude --prompt "Lis le fichier .onboarding-prompt.md et suis les instructions pour la premiere session avec $USER_NAME. Commence par te presenter et par lire le CLAUDE.md."
    fi
else
    echo -e "  ${DIM}Claude Code n'est pas installe.${NC}"
    echo -e "  ${DIM}Pour l'installer : npm install -g @anthropic-ai/claude-code${NC}"
    echo -e "  ${DIM}Puis : cd \"$VAULT_DIR\" && claude${NC}"
    echo -e ""
    echo -e "  ${DIM}A ta premiere session, dis a ton agent :${NC}"
    echo -e "  ${DIM}\"Lis le fichier .onboarding-prompt.md et guide-moi\"${NC}"
fi

echo ""
echo -e "  ${GREEN}C'est pret. Ton systeme t'attend.${NC}"
echo -e "  ${DIM}L'IA structure. Tu pilotes. Bon voyage.${NC}"
echo ""
