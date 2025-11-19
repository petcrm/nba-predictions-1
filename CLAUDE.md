# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

**{{APP_NAME}}** is {{APP_DESCRIPTION}}.

**Key Technologies:**
- Frontend: {{FRONTEND_FRAMEWORK}}
- Backend: {{API_FRAMEWORK}}
- Mobile: {{MOBILE_FRAMEWORK}}
- Database: {{DATABASE_TYPE}} with {{DATABASE_PROVIDER}}
- Testing: Vitest with 80% coverage threshold
- Package Manager: pnpm (workspace-aware)
- Documentation: TypeDoc, JSDoc

## Project Structure

**Project Type:** {{PROJECT_TYPE}}

```
{{#if PROJECT_TYPE == "monorepo"}}
apps/
  ├── api/       # Backend API
  ├── web/       # Web application
  └── mobile/    # Mobile application
packages/
  ├── shared/    # Shared utilities
  └── types/     # TypeScript types
{{else}}
src/
  ├── api/       # API routes and controllers
  ├── components/# UI components
  ├── lib/       # Utilities and helpers
  └── types/     # TypeScript types
{{/if}}
```

**Important:** Use `pnpm` for all package management (not npm or yarn).

## Common Commands

### Testing
```bash
# Run all tests with coverage (must meet 80% threshold)
pnpm test

# Run tests with verbose output
pnpm test -- --verbose

# Generate coverage report
pnpm test -- --coverage

# View coverage UI
pnpm test -- --ui
```

### Documentation
```bash
# Generate API documentation with TypeDoc
pnpm docs:generate

# Check documentation coverage (must be 80%+)
pnpm docs:check

# Serve documentation locally
pnpm docs:serve
```

### API Specification
```bash
# Bundle OpenAPI spec
pnpm api:spec

# Validate OpenAPI spec
pnpm api:validate
```

## Architecture Patterns

This project follows these architectural patterns (defined in `architect.yaml`):

1. **Repository Pattern** - All data access goes through repositories (`src/repositories/`)
2. **Service Layer** - Business logic isolated in services (`src/services/`)
3. **DTO Pattern** - Data transfer objects for API contracts (`src/dto/`)

**Customize these patterns in architect.yaml for your specific needs.**

## Critical Development Rules

These rules are enforced by RULES.yaml and pre-commit hooks:

### Must-Do Requirements (Error if violated)

1. **Test Coverage**
   - All files must have corresponding `.spec.ts` or `.test.ts` files
   - Coverage must meet 80% threshold (branches, functions, lines, statements)

2. **TypeScript Typing**
   - All API endpoints must have explicit TypeScript types
   - Use `Promise<ResponseType>`, never `any`

### Optional Requirements (Enable in RULES.yaml as needed)

3. **Offline-First Architecture** (if enabled)
   - All features must support offline mode
   - Use patterns: `useOfflineQueue`, `syncQueue`, `IndexedDB`

4. **Multi-Tenant Data Scoping** (if enabled)
   - All database queries must include `{{TENANT_ID_FIELD}}` filtering
   - Pattern: Database queries with tenant scoping

5. **Database Security** (if enabled)
   - All database queries must use proper security patterns
   - Pattern defined in RULES.yaml

## Development Workflow with MCP Tools

This project uses MCP (Model Context Protocol) servers for scaffolding and architecture validation.

### Before Writing Code

1. **Scaffold new features:**
   ```
   # List available scaffolding methods
   Use list-scaffolding-methods MCP tool

   # Generate boilerplate
   Use use-scaffold-method MCP tool
   ```

2. **Understand patterns:**
   ```
   # Get design patterns for the file you're about to edit
   Use get-file-design-pattern MCP tool
   ```

### After Writing Code

```
# Validate code against architecture rules
Use review-code-change MCP tool
```

## Project Management (CCPM)

This project uses Claude Code Project Management system located in `.claude/commands/pm/`.

### Common PM Commands

```bash
# Create new PRD (Product Requirement Document)
/pm:prd-new [feature-name]

# Create and track epic
/pm:epic-oneshot [feature-name]

# Start working on an issue
/pm:issue-start [issue-number]

# View project status
/pm:status

# Daily standup report
/pm:standup

# Next priority work item
/pm:next
```

### Alternative: AB Method

For complex features, use the AB Method workflow system in `.ab-method/`:

```bash
# Create task with incremental development plan
/create-task [description]

# Create mission from task
/create-mission

# Resume work on existing task
/resume-task

# Resume mission
/resume-mission
```

## OpenSpec Workflow

This project uses OpenSpec for spec-driven development. See `AGENTS.md` and `openspec/` directory.

### Creating Changes

```bash
# Create new spec proposal
/openspec:proposal [feature-name]

# Apply approved spec
/openspec:apply [feature-name]

# Archive deployed spec
/openspec:archive [feature-name]
```

## Pre-commit Hooks

Pre-commit hooks (`.husky/pre-commit`) automatically run:
1. Documentation coverage check (must be 80%+)
2. Test suite with coverage (must be 80%+)
3. Lint-staged for code formatting

**Important:** All hooks must pass before commits are allowed.

## Test Execution Rules

Follow patterns from `.claude/rules/test-execution.md`:

1. **Always use test-runner agent** from `.claude/agents/test-runner.md`
2. **No mocking** (unless absolutely necessary) - use real services for accurate results
3. **Verbose output** - capture everything for debugging
4. **Check test structure first** - before assuming code bugs

## Documentation Requirements

From `.husky/pre-commit` enforcement:
- JSDoc comments required for public APIs
- Documentation coverage must meet 80% threshold
- Use `/docs:auto-document [feature-name]` to generate docs after implementation

## Custom Templates

Scaffolding templates are defined in `.scaffold.json`:

1. **nestjs-endpoint** (or your backend framework endpoint)
   - Variables: resourceName, includeAuth, includeOffline

2. **nextjs-page** (or your frontend framework page)
   - Variables: pageName, includeRealtime

**Add your own templates in `templates/templates/` and register in `.scaffold.json`.**

## MCP Servers

Configured in `.mcp.json`:
- **scaffold-mcp** - Boilerplate generation and scaffolding
- **architect-mcp** - Architecture validation and design pattern guidance

## Important Notes

- **Package Manager:** Always use `pnpm` (not npm/yarn) due to workspace configuration
- **Coverage Threshold:** 80% for branches, functions, lines, and statements (enforced by vitest.config.ts)
- **GitHub Integration:** Repository config managed by `.claude/ccpm.config` for issue creation
- **Session Context:** Use `.claude/context/` for preserving context across sessions

## Technology-Specific Guidelines

### {{FRONTEND_FRAMEWORK}} (Frontend)
- Follow framework best practices
- Component structure: [Define your convention]
- State management: [Define your approach]
- Routing: [Define your routing strategy]

### {{API_FRAMEWORK}} (Backend)
- Follow framework best practices
- API structure: Controller → Service → Repository
- Error handling: [Define your strategy]
- Validation: [Define your approach]

### {{DATABASE_PROVIDER}} (Database)
{{#if MULTI_TENANT == "true"}}
- **CRITICAL:** All queries MUST include {{TENANT_ID_FIELD}} filtering
- Never bypass tenant scoping
{{/if}}
- Migration strategy: [Define your approach]
- Query patterns: [Define your conventions]

### Testing Strategy
- Unit tests: Test individual functions/methods
- Integration tests: Test API endpoints and database operations
- E2E tests: Test complete user workflows (if Playwright enabled)
- Coverage requirement: 80% minimum

## Custom Instructions for AI Assistants

### When Creating New Features
1. Check existing patterns in `architect.yaml`
2. Use scaffolding templates when available
3. Follow naming conventions from similar files
4. Add tests BEFORE marking feature complete
5. Update documentation with JSDoc comments
6. Run coverage check before committing

### When Fixing Bugs
1. Write a failing test that reproduces the bug
2. Fix the code to make the test pass
3. Verify coverage hasn't decreased
4. Update relevant documentation

### When Refactoring
1. Ensure test coverage is adequate FIRST
2. Make incremental changes
3. Run tests after each change
4. Maintain or improve coverage percentage
5. Update architecture patterns if needed

## Performance Considerations

- Database query optimization: [Define your strategy]
- Caching strategy: [Define your approach]
- API rate limiting: [Define your limits]
- Frontend bundle size: [Define your targets]

## Security Guidelines

{{#if INCLUDE_AUTH == "true"}}
- Authentication: {{AUTH_PROVIDER}}
- Authorization: [Define your RBAC/ABAC strategy]
{{/if}}
{{#if MULTI_TENANT == "true"}}
- Multi-tenancy: ALWAYS filter by {{TENANT_ID_FIELD}}
{{/if}}
- Input validation: [Define your approach]
- SQL injection prevention: Use parameterized queries
- XSS prevention: [Define your sanitization strategy]
- CSRF protection: [Define your approach]

## Deployment & CI/CD

- CI/CD Platform: GitHub Actions (see `.github/workflows/`)
- Deployment target: [Define your deployment strategy]
- Environment variables: Managed via `.env` files (never commit secrets)
- Database migrations: [Define your migration strategy]

## Troubleshooting Common Issues

### Tests Failing Locally
1. Clear node_modules: `rm -rf node_modules && pnpm install`
2. Check for environment variables
3. Verify database connection (if applicable)
4. Run with verbose: `pnpm test -- --verbose`

### Pre-commit Hooks Failing
1. Run tests manually: `pnpm test`
2. Check documentation coverage: `pnpm docs:check`
3. Fix issues before committing
4. Reinstall hooks if needed: `pnpm prepare`

### Scaffolding Not Working
1. Verify MCP servers in `.mcp.json`
2. Check template paths in `.scaffold.json`
3. Ensure templates exist in `templates/templates/`

## Project-Specific Notes

[Add any project-specific guidelines, conventions, or gotchas here]

---

**Last Updated:** [Date]
**Template Version:** 1.0
**Customize this file as your project evolves!**
