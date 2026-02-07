# NILA Blueprint

**Un systeme de pilotage de vie — pas une to-do list.**

Construit avec Obsidian, PARA et Claude Code. L'humain pilote, l'IA structure.

---

Tu as trop de projets. Tu dors mal parce que ta tete ne s'arrete jamais. Tu as essaye Notion, Todoist, du papier — rien n'a tenu. Tu veux utiliser l'IA pour de vrai, pas juste pour generer du texte. Ce repo est la pour ca.

## Ce que c'est

NILA Blueprint est un systeme complet pour piloter ta vie et tes projets, avec une IA qui te connait et qui t'aide a garder le cap.

Il combine quatre piliers :

1. **Une carte interieure** — vision, elans, phases de vie, roue de vie, portrait psychologique. Le systeme part de qui tu es, pas de tes taches.
2. **PARA** — une methode d'organisation en 4 categories (Projets, Areas, Ressources, Archives) adaptee dans Obsidian.
3. **Un agent IA personnel** — un fichier `CLAUDE.md` qui configure Claude Code comme copilote persistant, avec ta bio, tes valeurs, tes commandes.
4. **Des rituels** — daily note, weekly review, cockpit operationnel, commandes de challenge.

**Le systeme est pilote par l'humain.** L'IA ne decide rien. Elle structure, elle challenge, elle connecte. Mais c'est toi qui donnes la direction. C'est un usage positif de la technologie : une IA au service de ton plein potentiel, pas un robot qui pense a ta place.

## Ce que ce systeme n'est PAS

- **Pas un outil de productivite.** C'est un systeme de pilotage de vie. La productivite est un sous-produit, pas le but.
- **Pas une to-do list glorifiee.** Il y a des taches, oui. Mais elles sont au service d'une vision, d'elans, de phases de vie.
- **Pas "ChatGPT en mode organisation".** L'agent IA connait ton profil psychologique, tes valeurs, tes ombres. Il te challenge quand tu te disperses. Il cite tes propres mots. C'est un partenaire, pas un assistant.
- **Pas un plan rigide.** Le systeme respire avec le reel. Quand le chaos arrive (et il arrive toujours), les elans se mettent a jour, le cockpit reflete la realite, le `/challenge` recalibre.

## D'ou ca vient

Ce systeme est ne du pilotage de [LAOM](https://laom.fr) — un ecolieu de 21 hectares en Aveyron, France, avec le plus grand batiment en paille porteuse du monde en construction (850m2).

Je m'appelle Charly Aubert. Je gere 17 projets actifs, une equipe de 3 personnes, un chantier massif, et une famille. J'ai 19 phases de vie documentees, une simulation de vie jusqu'a 2067, et une strategie financiere sur 21 ans. Ce systeme est ce qui me permet de piloter tout ca sans perdre la tete.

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

Le script ne te demande pas juste des noms de dossiers. Il t'aide a reflechir :

1. **Qui tu es** — prenom, bio, nom de ton agent
2. **Ce qui te pese** — frustrations, probleme principal, ce que tu as deja essaye
3. **Ce qui te tire en avant** — elan actuel, journee ideale, mot de l'annee
4. **Ou tu vas** — vision a 3 ans, gros projet
5. **Tes domaines de vie** — casquettes, suggerees a partir de tes reponses
6. **Tes projets** — crees automatiquement avec le gros projet en premier
7. **Construction** — tout est cree, pre-rempli avec tes reponses, git initialise

A la fin, il lance une premiere session Claude Code guidee qui t'aide a remplir ta roue de vie, definir ta phase actuelle, et ecrire ton premier elan.

**Conseil : fais-le en vocal.** Parle tes reponses au lieu de les taper. Le flou dans ta tete deviendra de la clarte dans le systeme. C'est tout le principe.

---

## Structure creee

```
ton-vault/
├── 0-COCKPIT.md                ← source de verite (pre-rempli avec ta vision)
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
│   └── 0. Identite/
│       ├── elan.md             ← tes elans (pre-rempli)
│       ├── roue-de-vie.md      ← 9 dimensions /10
│       └── phase-intention.md  ← ta phase actuelle (pre-rempli)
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

## La carte interieure

Ce qui rend ce systeme different d'un Notion template, c'est la profondeur.

### Elans vs objectifs

Les objectifs sont figés, exterieurs, "il faut". Les elans sont vivants, interieurs, "ca me tire". Ton systeme tourne autour de tes elans — pas de tes KPIs.

Chaque dimanche, l'agent te demande : *"C'est quoi ton elan la ?"* Un elan actif peut devenir comble. Un nouveau peut emerger. Le systeme s'adapte.

### Phases de vie

Pas un CV — un trace de l'evolution interieure. Chaque phase a une intention, une tonalite emotionnelle, un contexte. Quand tu sais dans quelle phase tu es, les decisions de la semaine deviennent evidentes.

### Roue de vie

9 dimensions notees sur 10. L'agent challenge la plus basse et propose une action concrete. Pas de la theorie — une action, cette semaine.

### Vision longue

Projette ta vie sur 5, 10, 20 ans. Pas un plan rigide — une etoile polaire. Quand le chaos arrive, le systeme absorbe : les elans se mettent a jour, le cockpit reflete la realite, le `/challenge` recalibre. La vision reste. Le chemin s'adapte.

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
| `/decharge` | Vide ta tete en vocal. L'agent trie : action / incuber / emotion / archive. |
| `/roue` | Roue de vie. Challenge la dimension la plus basse. |
| `/phase` | Phase de vie actuelle. Alignement intentions/actions. |
| `/retro` | Retrospective : ce qui marche, ce qui ne marche pas, ce qui change. |

---

## Le Protocole Decision

Chaque decision prise en conversation declenche une cascade de mises a jour.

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

### Quand c'est le bordel dans ta tete
Lance `/decharge` en vocal. Parle pendant 5 minutes sans t'arreter. L'agent transforme le torrent en structure.

---

## Philosophie

- **L'humain pilote, l'IA structure** — l'agent ne decide rien. Il fait emerger l'ordre et la clarte. Mais c'est toi qui choisis la direction, qui valides, qui construis. C'est un usage de l'IA au service du plein potentiel humain.
- **Le vocal accelere la clarte** — parler a voix haute a ton agent fait emerger des idees que l'ecriture ne libere pas. L'IA prend le flou et te renvoie de la structure. C'est de la maïeutique augmentee.
- **Un systeme externe libere le cerveau** — le cerveau est fait pour avoir des idees, pas pour les stocker. Externalise l'inventaire, il se met a creer.
- **Les elans, pas les objectifs** — les objectifs cassent quand la realite change. Les elans s'adaptent. Pilote par ce qui te tire, pas par ce qu'il faut.
- **Le sequencage vaut plus que la productivite** — faire les bonnes choses dans le bon ordre. "Les 4 priorites, c'est zero priorite."
- **L'ordre est la condition de la liberte** — sans systeme, la liberte devient du chaos. Avec un systeme, la liberte devient de la creation.

---

## Aller plus loin

Ce repo est gratuit et open source. Si tu veux construire ce systeme en immersion sur 3 jours, avec un accompagnement personnalise :

**[Clarte](https://laom.fr/clarte/)** — un weekend immersif a LAOM (Aveyron) pour creer ton systeme de vie : Vision, PARA, Claude Code.

On ne se contente pas de creer des dossiers. On fait emerger ta carte interieure — tes valeurs, tes elans, tes phases, ta roue de vie. Et on configure un agent IA qui te connait et qui sait te challenger. En vocal, en collectif, dans un lieu magnifique.

- 3 jours / 2 nuits
- 12 places par session
- Prochaines sessions : 17-19 avril et 25-27 avril 2026

---

## License

MIT — fais-en ce que tu veux.

---

*Cree par [Charly Aubert](https://laom.fr). Systeme construit avec Claude Code (Anthropic). L'humain pilote, l'IA structure.*
