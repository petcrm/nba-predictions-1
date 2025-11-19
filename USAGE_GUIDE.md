# App Template Usage Guide

Complete guide for using this application template to bootstrap new projects.

## Table of Contents

1. [Getting Started](#getting-started)
2. [Setup Wizard](#setup-wizard)
3. [Manual Configuration](#manual-configuration)
4. [Project Structure](#project-structure)
5. [Development Workflow](#development-workflow)
6. [AI-Assisted Development](#ai-assisted-development)
7. [Customization](#customization)
8. [Best Practices](#best-practices)
9. [Troubleshooting](#troubleshooting)

## Getting Started

### Prerequisites

Ensure you have the following installed:
- **Node.js 18+** - JavaScript runtime
- **pnpm** - Fast, disk space efficient package manager
- **Git** - Version control
- **Docker** (optional) - For containerized development

Install pnpm globally if not already installed:
```bash
npm install -g pnpm
```

### Quick Start

1. **Clone or copy the template:**
   ```bash
   # Clone
   git clone <template-repo-url> my-new-app
   cd my-new-app

   # Or copy
   cp -r /path/to/app-template my-new-app
   cd my-new-app
   ```

2. **Run setup wizard:**
   ```bash
   ./setup.sh
   ```

3. **Start developing:**
   ```bash
   pnpm install  # If not done by wizard
   pnpm test     # Verify setup
   pnpm dev      # Start development
   ```

## Setup Wizard

The interactive setup wizard (`./setup.sh`) guides you through configuring your project.

### Wizard Steps

#### 1. Basic Information
- **Application name** - Lowercase, no spaces (e.g., `my-app`)
- **Description** - Brief project summary
- **Author** - Your name and email

#### 2. Project Structure
Choose between:
- **Monorepo** - Multiple apps in `apps/`, shared code in `packages/`
- **Monolith** - Single application in `src/`

#### 3. Technology Stack

**Frontend Options:**
- Next.js (recommended for React applications)
- React (for libraries or custom setup)
- Vue
- Svelte

**Backend Options:**
- NestJS (recommended for TypeScript APIs)
- Express (minimal, flexible)
- Fastify (high performance)
- Hono (edge-optimized)

**Mobile Options:**
- React Native (JavaScript/React)
- Flutter (Dart)
- Capacitor (Web-based)

#### 4. Database Configuration

**Database Types:**
- PostgreSQL (recommended for production)
- MySQL
- MongoDB
- SQLite (for prototyping)

**Providers/ORMs:**
- Supabase (PostgreSQL + auth + realtime)
- Prisma (type-safe ORM)
- Drizzle (lightweight ORM)
- TypeORM (enterprise-grade)
- Raw SQL (full control)

**Multi-tenancy:**
- Enable if building SaaS with multiple customers
- Specify tenant ID field name (e.g., `tenant_id`, `org_id`)

#### 5. Authentication

**Providers:**
- Supabase Auth (integrated with Supabase)
- Auth0 (enterprise SSO)
- NextAuth (flexible, open-source)
- Clerk (modern auth UX)
- Custom (roll your own)

#### 6. Features

Optional features:
- **Offline-first** - IndexedDB + sync queue
- **Realtime** - WebSocket/SSE support
- **Docker** - Containerization configs

#### 7. Branding

Customize colors for documentation and UI:
- Primary color (main brand color)
- Light color (hover states, accents)
- Dark color (dark mode variant)

Format: Hex colors (e.g., `#0D9373`)

#### 8. Repository

Optionally configure GitHub repository:
- Enables CCPM issue integration
- Sets up GitHub Actions
- Configures documentation links

### Post-Wizard Actions

After the wizard completes:

1. **Review generated files:**
   - `package.json` - Dependencies and scripts
   - `CLAUDE.md` - AI assistant guidelines
   - `RULES.yaml` - Development rules
   - `.env.template` - Environment variables

2. **Install dependencies:**
   ```bash
   pnpm install
   ```

3. **Run tests:**
   ```bash
   pnpm test
   ```

4. **Commit initial setup:**
   ```bash
   git add .
   git commit -m "Initial project setup from template"
   ```

## Manual Configuration

If you prefer manual configuration or need to adjust settings:

### 1. Replace Template Variables

Use find and replace for these variables:

```bash
# Core variables
{{APP_NAME}}          → your-app-name
{{APP_DESCRIPTION}}   → Your app description
{{PROJECT_TYPE}}      → monorepo or monolith

# Technology
{{FRONTEND_FRAMEWORK}} → Next.js, React, etc.
{{API_FRAMEWORK}}      → NestJS, Express, etc.
{{DATABASE_TYPE}}      → PostgreSQL, MySQL, etc.
{{DATABASE_PROVIDER}}  → Supabase, Prisma, etc.
{{AUTH_PROVIDER}}      → NextAuth, Auth0, etc.

# Branding
{{PRIMARY_COLOR}}      → #yourcolor
{{LIGHT_COLOR}}        → #yourcolor
{{DARK_COLOR}}         → #yourcolor
{{GITHUB_REPO_URL}}    → https://github.com/user/repo
```

**Using sed (Unix):**
```bash
find . -type f -not -path "*/node_modules/*" \
  -exec sed -i 's/{{APP_NAME}}/my-app/g' {} +
```

**Using editor:**
Most editors have "find and replace in files" functionality (Ctrl+Shift+H in VS Code).

### 2. Configure Environment Variables

Copy and customize:
```bash
cp .env.template .env
# Edit .env with your values
```

### 3. Update Configuration Files

**package.json:**
```json
{
  "name": "your-app-name",
  "description": "Your app description"
}
```

**docs.json:**
```json
{
  "name": "Your App Name",
  "colors": {
    "primary": "#yourcolor"
  }
}
```

**RULES.yaml:**
Enable/disable rules based on your needs:
```yaml
- id: offline-first
  enabled: true  # Set to true if needed
```

## Project Structure

### Monorepo Structure

```
my-app/
├── apps/
│   ├── web/              # Next.js web app
│   │   ├── src/
│   │   ├── public/
│   │   └── package.json
│   ├── api/              # NestJS backend
│   │   ├── src/
│   │   ├── test/
│   │   └── package.json
│   └── mobile/           # React Native app
│       ├── src/
│       └── package.json
├── packages/
│   ├── shared/           # Shared utilities
│   │   ├── src/
│   │   └── package.json
│   └── types/            # Shared TypeScript types
│       ├── src/
│       └── package.json
├── .claude/              # AI tooling
├── .ab-method/           # Workflow system
├── openspec/             # Specifications
├── templates/            # Scaffolding
└── package.json          # Workspace root
```

### Monolith Structure

```
my-app/
├── src/
│   ├── api/              # API routes
│   ├── components/       # UI components
│   ├── lib/              # Utilities
│   ├── types/            # TypeScript types
│   └── app/              # Application logic
├── public/               # Static assets
├── test/                 # Tests
├── .claude/              # AI tooling
├── .ab-method/           # Workflow system
├── openspec/             # Specifications
├── templates/            # Scaffolding
└── package.json
```

## Development Workflow

### 1. Daily Development

```bash
# Start development server
pnpm dev

# Run tests in watch mode
pnpm test:watch

# Run linters
pnpm lint

# Format code
pnpm format
```

### 2. Creating New Features

#### Using AI Scaffolding

```
# Claude Code command
List available scaffolding methods

# Select and use template
Use scaffold method: nestjs-endpoint
  resourceName: users
  includeAuth: true
  includeOffline: false
```

#### Manual Creation

1. Create feature files
2. Write tests first (TDD)
3. Implement functionality
4. Verify coverage ≥80%
5. Commit changes

### 3. Testing

```bash
# Run all tests
pnpm test

# Run specific test file
pnpm test path/to/test.spec.ts

# Run with UI
pnpm test:ui

# Generate coverage report
pnpm test -- --coverage
```

**Coverage requirements:**
- Branches: 80%
- Functions: 80%
- Lines: 80%
- Statements: 80%

### 4. Documentation

```bash
# Generate API docs
pnpm docs:generate

# Check documentation coverage
pnpm docs:check

# Serve docs locally
pnpm docs:serve
```

Open `http://localhost:3000` to view documentation.

### 5. Committing Changes

Pre-commit hooks automatically:
- Run tests with coverage check
- Check documentation coverage
- Format code with lint-staged

If hooks fail, fix issues before committing:
```bash
# Run hooks manually
pnpm test
pnpm docs:check
pnpm lint
```

## AI-Assisted Development

### Claude Code Project Management (CCPM)

Track work using built-in PM commands:

```bash
# Create Product Requirement Document
/pm:prd-new user-authentication

# Create epic from PRD
/pm:epic-new user-authentication

# Start working on GitHub issue
/pm:issue-start 42

# View current status
/pm:status

# Daily standup report
/pm:standup

# Get next priority item
/pm:next

# View blocked items
/pm:blocked
```

### AB Method Workflow

For complex feature development:

```bash
# Create new task
/create-task "Implement user dashboard with analytics"

# Create mission from task
/create-mission

# Resume existing task
/resume-task

# Resume mission
/resume-mission
```

### OpenSpec Workflow

Specification-driven development:

```bash
# Create specification proposal
/openspec:proposal user-notifications

# Review and approve in openspec/changes/

# Apply specification
/openspec:apply user-notifications

# Archive after deployment
/openspec:archive user-notifications
```

### Using AI Agents

Specialized agents in `.claude/agents/`:

- **test-runner** - Run tests and analyze results
- **code-analyzer** - Code quality analysis
- **nextjs-backend-architect** - Architecture guidance
- **playwright-e2e-tester** - E2E test creation
- **qa-code-auditor** - Security and quality audit

Invoke via Task tool in Claude Code.

## Customization

### Adding New Scaffolding Templates

1. **Create template file:**
   ```yaml
   # templates/templates/my-component.yaml
   name: my-component
   description: Custom component template
   files:
     - path: "src/components/{{componentName}}.tsx"
       content: |
         export function {{componentName}}() {
           return <div>{{componentName}}</div>
         }
   ```

2. **Register in .scaffold.json:**
   ```json
   {
     "templates": [
       {
         "name": "my-component",
         "path": "templates/templates/my-component.yaml",
         "description": "Custom component template",
         "variables": [
           {
             "name": "componentName",
             "required": true
           }
         ]
       }
     ]
   }
   ```

### Adding Custom AI Agents

1. **Create agent file:**
   ```markdown
   # .claude/agents/my-specialist.md

   You are a specialist in [domain]. When invoked:

   1. [Primary task]
   2. [Secondary task]
   3. [Deliverable]

   Rules:
   - [Rule 1]
   - [Rule 2]
   ```

2. **Reference in commands or rules**

### Modifying Architecture Patterns

Edit `architect.yaml`:
```yaml
patterns:
  - name: Custom Pattern
    description: Your pattern description
    example: path/to/example
```

### Adding Development Rules

Edit `RULES.yaml`:
```yaml
rules:
  - id: my-custom-rule
    description: Enforce custom convention
    severity: error
    pattern: "regex-pattern"
    enabled: true
```

## Best Practices

### 1. Testing
- Write tests before implementation (TDD)
- Maintain ≥80% coverage
- Test business logic thoroughly
- Use integration tests for APIs

### 2. Code Organization
- Follow patterns in `architect.yaml`
- Keep components small and focused
- Use TypeScript types everywhere
- Document public APIs with JSDoc

### 3. Git Workflow
- Use feature branches
- Write clear commit messages
- Reference issues in commits
- Keep commits atomic

### 4. Security
- Never commit secrets
- Use environment variables
- Validate all inputs
- Follow OWASP guidelines

### 5. Performance
- Profile before optimizing
- Use caching strategically
- Monitor bundle sizes
- Optimize database queries

## Troubleshooting

### Setup Wizard Fails

**Problem:** Permission denied
```bash
chmod +x setup.sh
./setup.sh
```

**Problem:** pnpm not found
```bash
npm install -g pnpm
```

### Tests Failing

**Problem:** Coverage below 80%
- Add tests for uncovered code
- Check coverage report: `pnpm test -- --coverage`

**Problem:** Tests timing out
- Increase timeout in test files
- Check for async issues

### Pre-commit Hooks Not Running

```bash
# Reinstall hooks
pnpm prepare

# Verify hooks exist
ls -la .husky/

# Make hooks executable
chmod +x .husky/*
```

### Scaffolding Not Working

**Problem:** MCP server errors
- Check `.mcp.json` configuration
- Verify server is running
- Try restarting Claude Code

**Problem:** Template not found
- Verify path in `.scaffold.json`
- Check file exists in `templates/templates/`

### Build Errors

**Problem:** Module not found
```bash
rm -rf node_modules
pnpm install
```

**Problem:** Type errors
- Check `tsconfig.json`
- Update TypeScript: `pnpm add -D typescript@latest`

### Environment Issues

**Problem:** Environment variables not loading
- Verify `.env` file exists
- Check file is in project root
- Restart development server

## Getting Help

- **Documentation:** `pnpm docs:serve`
- **AI Assistant:** Use CCPM or AB Method commands
- **Issues:** Create GitHub issue if repo configured
- **Community:** [Link to community if available]

## Next Steps

After setup:
1. ✅ Review and customize configuration files
2. ✅ Set up your development environment
3. ✅ Create your first feature using scaffolding
4. ✅ Write tests and verify coverage
5. ✅ Set up CI/CD pipeline
6. ✅ Configure deployment

---

**Happy coding! 🚀**
