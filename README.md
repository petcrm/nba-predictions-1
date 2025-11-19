# {{APP_NAME}}

> {{APP_DESCRIPTION}}

## 🚀 Quick Start

This is a comprehensive application template with production-ready tooling, testing infrastructure, and AI-assisted development workflows.

### Prerequisites

- Node.js 18+ and pnpm
- Git
- (Optional) Docker for containerized development

### Initial Setup

1. **Clone or download this template**
   ```bash
   git clone <this-repo-url> {{APP_NAME}}
   cd {{APP_NAME}}
   ```

2. **Run the interactive setup wizard**
   ```bash
   ./setup.sh
   ```

   The wizard will guide you through:
   - Project configuration
   - Technology stack selection
   - Database and authentication setup
   - Feature flags
   - Brand customization

3. **Start development**
   ```bash
   pnpm install        # If not done by setup wizard
   pnpm test           # Verify everything works
   pnpm dev            # Start development server
   ```

## 📁 Project Structure

```
{{APP_NAME}}/
├── apps/                    # Applications (monorepo mode)
│   ├── web/                # Web application
│   ├── api/                # Backend API
│   └── mobile/             # Mobile application
├── packages/               # Shared packages (monorepo mode)
│   ├── shared/            # Shared utilities
│   └── types/             # TypeScript types
├── .claude/               # AI assistant configuration
│   ├── agents/           # Specialized AI agents
│   ├── commands/         # Custom slash commands
│   ├── rules/            # Development rules
│   └── scripts/          # Automation scripts
├── .ab-method/           # AB Method workflow system
├── openspec/             # Specification-driven development
├── templates/            # Code scaffolding templates
├── .github/              # GitHub Actions CI/CD
├── .husky/               # Git hooks
├── docs/                 # Documentation
├── architect.yaml        # Architecture patterns
├── RULES.yaml            # Development rules
├── vitest.config.ts      # Test configuration
└── setup.sh              # Setup wizard
```

## 🛠 Available Scripts

```bash
# Development
pnpm dev                # Start development server
pnpm build              # Build for production
pnpm start              # Start production server

# Testing
pnpm test               # Run tests with coverage
pnpm test:watch         # Watch mode
pnpm test:ui            # Visual test UI

# Documentation
pnpm docs:generate      # Generate API documentation
pnpm docs:check         # Check documentation coverage
pnpm docs:serve         # Serve documentation locally

# API Specification
pnpm api:spec           # Bundle OpenAPI specification
pnpm api:validate       # Validate API specification
```

## 🤖 AI-Assisted Development

This template includes a comprehensive AI tooling system powered by Claude Code.

### Core Features

1. **CCPM (Claude Code Project Management)**
   - Issue tracking and epic management
   - Automated standup reports
   - Work prioritization

2. **AB Method Workflow**
   - Task-based incremental development
   - Mission tracking
   - Progress documentation

3. **OpenSpec System**
   - Specification-driven development
   - Proposal → Review → Implementation workflow
   - Automatic documentation generation

### Using AI Agents

The template includes specialized AI agents in `.claude/agents/`:
- `test-runner.md` - Automated testing
- `code-analyzer.md` - Code quality analysis
- `nextjs-backend-architect.md` - Architecture guidance
- And more...

### Custom Commands

Available slash commands (see `.claude/commands/`):
- `/pm:prd-new [feature]` - Create PRD
- `/pm:issue-start [number]` - Start working on issue
- `/pm:status` - Project status
- `/pm:next` - Next priority item

## 📐 Architecture Patterns

This template enforces the following architectural patterns (defined in `architect.yaml`):

1. **Repository Pattern** - Data access through repositories
2. **Service Layer** - Business logic in services
3. **DTO Pattern** - Data transfer objects for API contracts

Customize these patterns in `architect.yaml` for your specific needs.

## ✅ Development Rules

Development rules are enforced via `RULES.yaml` and pre-commit hooks:

### Universal Rules (Always Enforced)
- ✅ Test coverage must be ≥80%
- ✅ All API endpoints must have TypeScript types
- ✅ All files must have corresponding test files

### Optional Rules (Enable as Needed)
- 🔧 Offline-first architecture
- 🔧 Multi-tenancy data scoping
- 🔧 Database security patterns

Enable/disable rules in `RULES.yaml` by setting `enabled: true/false`.

## 🧪 Testing

This template uses **Vitest** with strict coverage thresholds:

```yaml
Coverage Requirements:
  - Branches: 80%
  - Functions: 80%
  - Lines: 80%
  - Statements: 80%
```

Pre-commit hooks ensure all tests pass and coverage is met before commits are allowed.

## 📚 Documentation

### Auto-Generated Documentation
- **API Docs**: TypeDoc generates API documentation from JSDoc comments
- **Coverage**: `documentation` package tracks documentation coverage
- **OpenAPI**: Swagger specification for REST APIs

### Documentation Standards
- JSDoc comments required for all public APIs
- Documentation coverage must be ≥80%
- Use `/docs:auto-document [feature]` to generate docs

## 🔨 Scaffolding New Code

Use the MCP scaffolding system to generate boilerplate:

```bash
# List available templates
# (Use MCP list-scaffolding-methods tool)

# Generate from template
# (Use MCP use-scaffold-method tool)
```

Templates are defined in `templates/templates/` and configured in `.scaffold.json`.

### Available Templates
- `nestjs-endpoint` - Backend API endpoint
- `nextjs-page` - Frontend page
- Add your own in `templates/templates/`

## 🚢 Deployment

### Docker Support
If you enabled Docker during setup:
```bash
docker-compose up -d    # Start services
docker-compose down     # Stop services
```

### CI/CD
GitHub Actions workflows in `.github/workflows/`:
- `ci.yml` - Run tests and quality checks
- `documentation.yml` - Generate and publish docs

## 🔧 Customization Guide

### 1. Update Brand Identity
- Modify colors in `docs.json`
- Update logos in `docs/logo/`
- Customize favicon

### 2. Configure Development Rules
- Edit `RULES.yaml` to enable/disable rules
- Add custom patterns for your stack
- Adjust severity levels

### 3. Customize AI Agents
- Edit agents in `.claude/agents/`
- Add domain-specific agents
- Configure agent behavior for your workflow

### 4. Add Scaffolding Templates
- Create new templates in `templates/templates/`
- Register in `.scaffold.json`
- Define template variables

### 5. Configure MCP Servers
- Edit `.mcp.json` to add/remove MCP servers
- Configure server-specific options
- Add custom MCP integrations

## 🐛 Troubleshooting

### Tests Failing
1. Check coverage thresholds in `vitest.config.ts`
2. Run `pnpm test:ui` for visual debugging
3. Ensure all files have corresponding test files

### Pre-commit Hooks Not Running
```bash
pnpm prepare            # Reinstall hooks
chmod +x .husky/*       # Ensure execute permissions
```

### Setup Wizard Errors
- Ensure pnpm is installed globally
- Verify Node.js version (18+)
- Check file permissions on setup.sh

## 📖 Learning Resources

- **CLAUDE.md** - Guidelines for AI assistants working on this project
- **AGENTS.md** - AI agent documentation and usage
- **architect.yaml** - Architecture patterns reference
- **RULES.yaml** - Development rules reference

## 🤝 Contributing

1. Create feature branch from `main`
2. Make changes following patterns in `architect.yaml`
3. Ensure tests pass and coverage ≥80%
4. Run `/pm:issue-start [number]` to track work
5. Submit PR with clear description

## 📄 License

{{LICENSE_TYPE}}

## 🙋 Support

- **Issues**: {{GITHUB_REPO_URL}}/issues
- **Documentation**: Run `pnpm docs:serve`
- **AI Assistance**: Use CCPM commands or AB Method workflows

---

**Built with [App Template](https://github.com/yourusername/app-template)** - A comprehensive starter template with production-ready tooling and AI-assisted development workflows.
