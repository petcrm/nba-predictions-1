# Quick Start Guide

**Get your new project up and running in 5 minutes.**

## Prerequisites
```bash
node --version    # Requires 18+
npm install -g pnpm
```

## Setup Steps

### 1. Copy Template
```bash
cp -r /path/to/app-template my-new-project
cd my-new-project
```

### 2. Run Setup Wizard
```bash
./setup.sh
```

Answer the prompts:
- App name: `my-new-project`
- Description: Your project description
- Project type: Monorepo or Monolith
- Frontend: Next.js / React / Vue / Svelte
- Backend: NestJS / Express / Fastify / Hono
- Mobile: React Native / Flutter / Capacitor / None
- Database: PostgreSQL / MySQL / MongoDB / SQLite
- Database Provider: Supabase / Prisma / Drizzle / TypeORM
- Auth: Choose provider or skip
- Features: Offline / Realtime / Docker
- Colors: Brand colors (hex format)
- GitHub: Repository URL (optional)

### 3. Install & Test
```bash
pnpm install
pnpm test
```

### 4. Start Development
```bash
pnpm dev
```

## Common Commands

### Development
```bash
pnpm dev          # Start dev server
pnpm build        # Build for production
pnpm test         # Run tests with coverage
pnpm test:watch   # Watch mode
pnpm test:ui      # Visual test UI
```

### Documentation
```bash
pnpm docs:generate   # Generate API docs
pnpm docs:check      # Check coverage
pnpm docs:serve      # Serve docs locally
```

### AI Project Management
```bash
/pm:status           # Project status
/pm:next             # Next priority item
/pm:prd-new [name]   # Create PRD
/pm:issue-start [#]  # Start work on issue
```

### AB Method Workflow
```bash
/create-task [desc]  # Create new task
/create-mission      # Create mission
/resume-task         # Resume work
/resume-mission      # Resume mission
```

## File Structure

```
my-new-project/
├── apps/            # Your applications (monorepo)
├── packages/        # Shared code (monorepo)
├── src/             # Source code (monolith)
├── .claude/         # AI tooling
├── setup.sh         # Setup wizard
└── [config files]
```

## Need Help?

- **Full Guide:** [USAGE_GUIDE.md](USAGE_GUIDE.md)
- **Variables:** [TEMPLATE_VARIABLES.md](TEMPLATE_VARIABLES.md)
- **AI Guidelines:** [CLAUDE.md](CLAUDE.md)
- **Verification:** `./verify-template.sh`

## Troubleshooting

**Problem:** Permission denied on setup.sh
```bash
chmod +x setup.sh
./setup.sh
```

**Problem:** Tests failing
```bash
pnpm install
pnpm test -- --verbose
```

**Problem:** Hooks not running
```bash
pnpm prepare
chmod +x .husky/*
```

## What You Get

✅ Testing (Vitest, 80% coverage)
✅ Documentation (TypeDoc, JSDoc)
✅ AI Assistants (12 agents, 61 commands)
✅ Quality Gates (Pre-commit hooks)
✅ CI/CD (GitHub Actions)
✅ Scaffolding (MCP templates)
✅ Project Management (CCPM, AB Method)
✅ Specification System (OpenSpec)

---

**Ready to build something amazing? Run `./setup.sh` to get started! 🚀**
