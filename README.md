# NILA Blueprint

**A life operating system — not a to-do list.**

Built with Obsidian, PARA, and AI. You pilot, AI structures.

---

You have too many ideas and not enough structure. Your head never stops. You've tried Notion, Todoist, paper — nothing stuck. You want clarity — not cosmetic productivity. You want technology to help you become more yourself, not less.

This is what NILA Blueprint is for.

## What is this

NILA Blueprint is a complete system to pilot your life and projects, with an AI copilot that knows you and helps you hold the course.

It combines four pillars:

1. **An inner map** — vision, drives, life phases, life wheel. The system starts from who you are, not from your tasks.
2. **PARA** — a 4-zone organization method (Projects, Areas, Resources, Archives) in Obsidian.
3. **A personal AI copilot** — a `CLAUDE.md` file that configures Claude Code or OpenCode as a persistent partner, with your bio, your values, your rituals.
4. **Rituals** — daily notes, weekly reviews, brain dumps, challenges.

## Philosophy

**Drives over goals.** Goals are rigid, external, quantitative — they break when reality changes. Drives are alive, internal, qualitative — they adapt. Your system revolves around what pulls you forward, not what you "should" do.

**Voice-first.** When you type, you edit, you censor, you smooth. When you speak, you can't cheat. The AI takes the chaos, structures it, hands it back clean. It's maieutics — the art of bringing ideas to birth — with a partner that has infinite memory.

**Velocity = probability of success.** The faster you act, the faster you fail, the faster you arrive. This system removes friction. It externalizes your mental load so your brain is free to create, decide, and move.

**You pilot, AI structures.** The AI decides nothing. It surfaces order and clarity. But you choose the direction. A good AI system makes you more lucid, more free — not dependent.

## Quick Start

### Prerequisites

- [Obsidian](https://obsidian.md) (free) — for your vault
- An AI tool (see options below)

### Option A — OpenCode Desktop App (recommended)

Best for everyone. Open source, multi-model, Plan/Build modes.

1. Download [OpenCode Desktop](https://opencode.ai/download) (Mac / Windows / Linux)
2. Open the app, run `/connect` to set up your AI provider (Claude, OpenAI, Gemini, etc.)
3. Clone this repo: `git clone https://github.com/barwtoski/nila-blueprint.git`
4. Run `./init.sh` — it creates your vault and launches OpenCode
5. Or: open your vault folder in OpenCode Desktop and paste the content of `ONBOARDING-PROMPT.md`

**Why OpenCode:**
- **Plan mode** (Tab to toggle): the AI analyzes and reasons without touching anything — a metacognition layer
- **Build mode**: the AI executes, creates files, structures your system
- **Multi-model**: use Claude Opus, Codex, Gemini side by side
- **Works with existing subscriptions**: Claude Pro/Max, ChatGPT Plus/Pro, Gemini
- **Free** — you only pay for the LLM

### Option B — Claude Desktop App

Simplest if you just want to start.

1. Download [Claude Desktop](https://claude.ai/download) (Mac / Windows)
2. Subscribe to Claude Pro ($20/month) or Max ($100/month)
3. Open the "Code" tab, select your vault folder
4. Paste the content of `ONBOARDING-PROMPT.md` into your first conversation

### Option C — Terminal (CLI)

For developers.

```bash
# Install Claude Code
curl -fsSL https://claude.ai/install.sh | bash  # Mac/Linux
irm https://claude.ai/install.ps1 | iex          # Windows

# Or install OpenCode
brew install anomalyco/tap/opencode               # Mac
scoop install opencode                             # Windows

# Clone and run
git clone https://github.com/barwtoski/nila-blueprint.git
cd nila-blueprint
./init.sh
```

### Install voice input

Speaking to your AI is essential. It changes everything.

- **[SuperWhisper](https://superwhisper.com/)** (Mac) — recommended, continuous voice recognition
- **[WhisperFlow](https://whisperflow.com/)** (Mac/Windows) — alternative
- **Native dictation** as fallback: Mac (fn fn) / Windows (Win+H)

## The Onboarding Session

When you launch `init.sh` or paste `ONBOARDING-PROMPT.md`, the AI guides you through a maieutic session:

1. **Empty your mental load** — everything that's spinning in your head comes out
2. **Surface your drives** — not goals, not "shoulds" — what actually pulls you
3. **Set your vision** — where you're going in 3 years, the big project ahead
4. **Build the system** — life domains, projects, cockpit, life wheel, daily note
5. **Define tomorrow's focus** — one single thing

By the end, your mental load is visible, structured, filed. Your system is alive. Your first focus is set.

**Speak. Don't type. That's where clarity comes from.**

## Structure Created

```
your-vault/
├── CLAUDE.md                   ← your copilot's brain
├── 0-COCKPIT.md                ← your command center
├── 0 - DAILY NOTE/             ← one note per day
├── 0 - WEEKLY NOTE/            ← one review per week
├── 1 - INBOX/                  ← raw capture
├── 2 - PROJET/
│   ├── 1 - Incubateur projet/
│   │   ├── Frigo/              ← abandoned but not dead
│   │   ├── Froid/              ← someday
│   │   └── Tiede/              ← actively thinking about
│   └── 2 - Projet en cours/    ← active projects
├── 3 - AGENTS/                 ← your AI agents
├── 4 - CASQUETTES/             ← your life domains
│   └── 0. Identity/
│       ├── elan.md             ← your drives
│       ├── roue-de-vie.md      ← life wheel (9 dimensions /10)
│       └── phase-intention.md  ← current life phase
├── 5 - ARCHIVES/
│   ├── Abandon/
│   ├── Echec/
│   └── Succes/
├── 6 - GARDEN/                 ← knowledge garden
│   ├── 0. A lire/
│   ├── 1. Note litteraire/
│   ├── 2. Concept/
│   ├── 3. Insight/
│   └── 4. Archive/
└── 7 - RESSOURCES/
```

## Daily Rituals

These aren't slash commands — they're moments of life. Talk naturally to your copilot.

| When | What you say | What happens |
|------|-------------|--------------|
| **Morning** | "What's my focus today?" | AI reads your notes, proposes one focus |
| **When it's chaos** | "My head is full" | Brain dump. AI sorts: actions / projects / emotions / archive |
| **When you're stuck** | "Confront me" | AI rereads your own words, quotes them, asks the question you avoid |
| **Sunday** | "Let's do the weekly" | Review. Scores. Drives update. One focus for next week. |
| **Anytime** | Any decision | AI updates cockpit, notes, projects — nothing gets lost |

## The First Weeks

**Day 1:** First brain dump. One focus for tomorrow. You see your mental load — structured, visible.

**Week 1:** Morning focus habit. 2-3 brain dumps. First Sunday weekly review. Scores. Drives update. The system starts filling up.

**Week 2:** The AI quotes your own words from last week. Your context gets richer. First real challenge that hits — the AI confronts you with your own inconsistencies. You realize: you don't need to keep everything in your head anymore.

**Month 1:** The system is your copilot. Every conversation makes it smarter. Confidence builds — you put more in, you get more out. Velocity increases. Your drive gets clearer — or changes, and that's the sign it's working.

## Cost Transparency

**The setup phase (first 2-3 weeks)** is token-intensive: the AI reads, sorts, structures, creates files. If you're importing GPT exports, emails, notes — that's a lot of data.

| Phase | Recommended plan | Monthly cost |
|-------|-----------------|-------------|
| **Setup** (weeks 1-3) | Claude Max or API pay-as-you-go | ~$100/month or $50-100 in API |
| **Daily use** (after setup) | Claude Pro | $20/month |
| **Budget option** | OpenCode + DeepSeek or local models | Free to $5/month |

OpenCode works with your existing Claude Pro/Max subscription — no separate API key needed.

## ⚠️ A Word of Caution

Claude Code and OpenCode are extremely powerful tools. They can read, write, and modify any file in the folder you give them. These are proto-AGI systems — they reason, plan, and execute.

That's what makes them useful. But it requires vigilance:

- **Start with a dedicated folder** (your PARA vault), not your entire computer
- **Use Plan mode** in OpenCode to review before executing
- **Keep an eye** on what the AI does — you're the pilot
- **Back up your vault** with git (the init script does this automatically)

## Beyond life piloting

Once you master the tool, you can build much more: websites, SaaS products, automations — things that were impossible before for non-technical people. The AI codes for you. You describe what you want, it builds it.

## Full Tutorial (French)

For a complete step-by-step guide with philosophy, system explanation, and installation walkthrough:

→ **[charlyaubert.com/nila](https://charlyaubert.com/nila/)**

## Inspiration

This system was born from piloting [LAOM](https://laom.fr) — a 21-hectare ecolieu in Aveyron, France, with the world's largest load-bearing straw building under construction (850m²).

Architecture inspired by [Eliott Meunier](https://eliottmeunier.com/)'s Atomic Timing and Atomic Knowledge formations. What was added: AI as a piloting partner.

→ [Full story on laom.fr](https://laom.fr/blog/piloter-sa-vie-avec-une-ia/)

## Go deeper

**[Clarté](https://laom.fr/clarte/)** — A 3-day immersive workshop at LAOM (Aveyron, France) to build your life system in person: vision, PARA, AI copilot. 12 spots per session.

## License

MIT — do what you want with it.

---

*Created by [Charly Aubert](https://charlyaubert.com). Built with Claude Code (Anthropic) and OpenCode. You pilot, AI structures.*
