# Tytos Standards (Codex Edition)

OpenAI Codex CLI enforcement system for the Tytos team. Same standards as the [Claude Code version](https://github.com/mosesmrima/tytos-standards), adapted for Codex.

## Problems This Solves

1. **Mock data masking errors** — Hooks warn when stub/fake data is written
2. **Seed data in migrations** — Hooks warn when `INSERT INTO` in migration SQL
3. **Custom auth (NextAuth, JWT)** — PreToolUse hook blocks installation + PostToolUse warns on imports
4. **Custom UI components** — Hooks warn when Button/Modal/Card built from scratch
5. **Missing Docker** — AGENTS.md instructs to always include Docker setup

## Installation

### Step 1: Clone

```bash
git clone git@github.com:mosesmrima/tytos-standards-codex.git ~/tytos/standards-codex
```

### Step 2: Install Skills (user-level, one-time)

```bash
# Copy skills to your user-level Codex skills directory
mkdir -p ~/.codex/skills
cp -r ~/tytos/standards-codex/.codex/skills/* ~/.codex/skills/
```

This gives you the `tytos-standards` and `heroui-reference` skills across all projects.

### Step 3: Add to a Project

```bash
cd ~/tytos/your-project

# Copy AGENTS.md (the instruction file Codex reads)
cp ~/tytos/standards-codex/project-template/AGENTS.md ./AGENTS.md

# Copy .codex/ config (hooks + config.toml)
cp -r ~/tytos/standards-codex/project-template/.codex ./.codex
chmod +x .codex/hooks/*.sh

# Edit AGENTS.md — replace [PROJECT_NAME] with your project name

# Commit so all team members get it
git add AGENTS.md .codex/
git commit -m "chore: add Tytos team standards enforcement (Codex)"
git push
```

Once committed, every team member gets the hooks and AGENTS.md on `git pull`.

## What's Inside

### `AGENTS.md` — Instructions for Codex

Codex reads this at every session start. Contains:
- Mandatory tech stack (Supabase Auth, HeroUI, Prisma, etc.)
- Anti-patterns with code examples (mock data, custom auth, custom UI, seed in migrations)
- Testing discipline (interact, don't just look; never skip bugs)
- Behavioral guidance (surface assumptions, manage confusion, push back on bad ideas)
- Error handling policy (API envelope format)

### `.codex/hooks.json` — Automated Enforcement

| Hook | Event | What It Does |
|------|-------|-------------|
| `check-mock-data.sh` | PostToolUse | Warns on `const mock/stub/fake = [...]` in source files |
| `check-custom-auth.sh` | PostToolUse | Warns on `next-auth`, `jsonwebtoken`, `jose`, `passport` imports |
| `check-custom-components.sh` | PostToolUse | Warns on custom Button/Modal/Card/etc. without HeroUI/shadcn |
| `check-seed-in-migration.sh` | PostToolUse | Warns on `INSERT INTO` in migration SQL |
| `block-forbidden-packages.sh` | PreToolUse | **Blocks** `bun add next-auth`, `npm install passport`, etc. |
| Stop prompt | Stop | LLM verifies no violations before Codex stops |

### `.codex/config.toml` — Enables Hooks

```toml
[features]
codex_hooks = true
```

### Skills (`.codex/skills/`)

| Skill | What It Provides |
|-------|-----------------|
| `tytos-standards` | Approved stack, anti-pattern examples (BAD/GOOD), Supabase Auth patterns, Docker patterns |
| `heroui-reference` | 75+ HeroUI v3 components with import paths and code examples |

## How It Compares to Claude Code Version

| Feature | Claude Code (`tytos-standards`) | Codex (`tytos-standards-codex`) |
|---------|-------------------------------|--------------------------------|
| Instructions | `CLAUDE.md` | `AGENTS.md` |
| Config | `.claude/settings.json` | `.codex/config.toml` + `.codex/hooks.json` |
| Hooks | PostToolUse, Stop | PreToolUse, PostToolUse, Stop |
| Package blocking | Permission deny rules in settings.json | PreToolUse hook with `permissionDecision: deny` |
| Path-scoped rules | `.claude/rules/` with `paths:` frontmatter | Subdirectory `AGENTS.md` files |
| Skills | `.claude/skills/` or plugin | `.codex/skills/` |
| Distribution | Plugin marketplace | Git clone + copy |

## Approved Tech Stack

| Layer | Technology | Package |
|-------|-----------|---------|
| Runtime | Bun | `bun` |
| Framework | Next.js (App Router) | `next` |
| Auth | Supabase Auth | `@supabase/ssr`, `@supabase/supabase-js` |
| Database | Supabase PostgreSQL | `@prisma/client` |
| UI | HeroUI v3 (preferred) | `@heroui/react` |
| UI (alt) | shadcn/ui | `shadcn` |
| Styling | Tailwind CSS v4 | `tailwindcss` |
| Server State | TanStack Query | `@tanstack/react-query` |
| Client State | Zustand | `zustand` |
| Validation | Zod v4 | `zod` |

## Updating

```bash
cd ~/tytos/standards-codex
git pull

# Re-copy skills
cp -r .codex/skills/* ~/.codex/skills/

# For project-level updates, re-copy into your project:
cp ~/tytos/standards-codex/project-template/.codex/hooks.json /path/to/project/.codex/hooks.json
```

## Repository Structure

```
mosesmrima/tytos-standards-codex/
├── README.md
├── project-template/
│   ├── AGENTS.md                          # Master instructions (copy to project root)
│   └── .codex/
│       ├── config.toml                    # Enables hooks
│       ├── hooks.json                     # Hook wiring
│       └── hooks/
│           ├── check-mock-data.sh         # PostToolUse: mock data detection
│           ├── check-custom-auth.sh       # PostToolUse: auth violation detection
│           ├── check-custom-components.sh # PostToolUse: custom UI detection
│           ├── check-seed-in-migration.sh # PostToolUse: migration seed detection
│           └── block-forbidden-packages.sh # PreToolUse: blocks forbidden installs
└── .codex/
    └── skills/
        ├── tytos-standards/SKILL.md       # Standards reference
        └── heroui-reference/SKILL.md      # HeroUI v3 component catalog
```
