# NILA Blueprint

**Un systeme de pilotage personnel construit avec Obsidian, PARA et Claude Code.**

Tu as trop de projets. Tu dors mal parce que ta tete ne s'arrete jamais. Tu as essaye Notion, Todoist, du papier — rien n'a tenu. Ce repo est la pour ca.

---

## Ce que c'est

NILA Blueprint est un systeme complet pour organiser ta vie et tes projets, avec une IA qui te connait et qui t'aide a garder le cap.

Il combine trois piliers :

1. **PARA** — une methode d'organisation en 4 categories (Projets, Areas, Ressources, Archives) adaptee dans Obsidian
2. **Un agent IA personnel** — un fichier `CLAUDE.md` qui configure Claude Code comme copilote persistant, avec ta bio, tes valeurs, tes commandes
3. **Des rituels** — daily note, weekly review, cockpit operationnel, commandes de challenge

## D'ou ca vient

Ce systeme est ne du pilotage de [LAOM](https://laom.fr) — un ecolieu de 21 hectares en Aveyron, France, avec le plus grand batiment en paille porteuse du monde en construction (850m2).

Je m'appelle Charly Aubert. Je gere 17 projets actifs, une equipe de 3 personnes, un chantier massif, et une famille. Ce systeme est ce qui me permet de ne pas perdre la tete.

J'en parle en detail dans [cet article](https://laom.fr/blog/piloter-sa-vie-avec-une-ia/).

---

## Quickstart

### Prerequis

- [Obsidian](https://obsidian.md) (gratuit) — pour ton vault
- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) (optionnel mais recommande) — pour l'agent IA
- Git

### Installation

```bash
git clone https://github.com/barwtoski/nila-blueprint.git
cd nila-blueprint
./init.sh
```

Le script te pose des questions sur :
- Ton nom et celui de ton agent
- Tes domaines de vie (casquettes)
- Tes projets actifs
- Ou installer le vault

Puis il cree tout : structure PARA, templates, cockpit, agent IA, premiere daily note, repo Git initialise.

A la fin, il te propose de lancer une premiere session Claude Code pour remplir ton systeme.

---

## Structure creee

```
ton-vault/
├── 0-COCKPIT.md                ← source de verite operationnelle
├── CLAUDE.md                   ← configuration de ton agent IA
├── 0 - DAILY NOTE/             ← une note par jour
├── 0 - WEEKLY NOTE/            ← un bilan par semaine
├── 1 - INBOX/                  ← capture brute
├── 2 - PROJET/
│   ├── 1 - Incubateur projet/
│   │   ├── Frigo/              ← abandonne mais pas archive
│   │   ├── Froid/              ← a faire un jour
│   │   └── Tiede/              ← en reflexion active
│   └── 2 - Projet en cours/    ← avec deadline et prochaine action
├── 3 - AGENTS/                 ← tes agents IA
├── 4 - CASQUETTES/             ← tes domaines de vie
│   └── 0. Identite/            ← valeurs, elans, roue de vie
├── 5 - ARCHIVES/
│   ├── Abandon/
│   ├── Echec/
│   └── Succes/
├── 6 - GARDEN/                 ← jardin de connaissances
│   ├── 0. A lire/
│   ├── 1. Note litteraire/
│   ├── 2. Concept/
│   ├── 3. Insight/
│   └── 4. Archive/
└── 7 - RESSOURCES/
```

---

## Commandes de l'agent

Une fois Claude Code lance depuis ton vault, tu peux utiliser ces commandes :

| Commande | Ce qu'elle fait |
|----------|----------------|
| `/cockpit` | Etat global : ce qui avance, stagne, urge. Une action recommandee. |
| `/daily` | Compare aujourd'hui et hier. Focus du jour. Taches en retard. |
| `/weekly` | Bilan de la semaine. Scores. Mise a jour des elans. Focus suivant. |
| `/challenge` | Confronte tes actions a tes intentions. Cite tes propres mots. |
| `/plan [projet]` | Plan sequence pour un projet. Questions manquantes. |
| `/decharge` | Vide ta tete. L'agent trie : action / incuber / emotion / archive. |
| `/roue` | Roue de vie. Challenge la dimension la plus basse. |
| `/phase` | Phase de vie actuelle. Alignement intentions/actions. |
| `/retro` | Retrospective : ce qui marche, ce qui ne marche pas, ce qui change. |

---

## Le Protocole Decision

C'est la piece la plus importante du systeme.

**Regle** : chaque decision prise en conversation declenche une cascade de mises a jour.

L'agent met a jour automatiquement tous les endroits impactes :
1. Le cockpit (toujours)
2. La weekly note (si elle existe)
3. La daily note (si elle existe)
4. Le contexte de la casquette concernee
5. Le fichier intent.md du projet concerne
6. Le Garden (si nouveau concept ou insight)

Rien ne se perd. Chaque decision se propage.

---

## Rituels

### Chaque matin
Lance `/daily`. Definis ton focus du jour (un seul). Regarde les taches en retard.

### Chaque soir
Cree la daily note du lendemain. Note ce qui s'est passe aujourd'hui.

### Chaque dimanche
Lance `/weekly`. Fais le bilan. Mets a jour tes elans. Definis le focus de la semaine.

### Quand tu te disperses
Lance `/challenge`. L'agent relit tes propres mots et te demande si tes actions sont coherentes avec tes intentions.

---

## Philosophie

- **Un systeme externe libere le cerveau** — le cerveau est fait pour avoir des idees, pas pour les stocker
- **L'IA pense avec toi, pas pour toi** — c'est un miroir avec de la memoire, pas un decideur
- **Le sequencage vaut plus que la productivite** — faire les bonnes choses dans le bon ordre
- **L'ordre est la condition de la liberte** — sans systeme, la liberte devient du chaos

---

## Aller plus loin

Ce repo est gratuit et open source. Si tu veux construire ce systeme en immersion sur 3 jours, avec un accompagnement personnalise :

**[Clarte](https://laom.fr/clarte/)** — un weekend immersif a LAOM (Aveyron) pour creer ton systeme de vie : Vision, PARA, Claude Code.

- 3 jours / 2 nuits
- 12 places par session
- Prochaines sessions : 17-19 avril et 25-27 avril 2026

---

## License

MIT — fais-en ce que tu veux.

---

*Cree par [Charly Aubert](https://laom.fr). Systeme construit avec Claude Code (Anthropic).*
