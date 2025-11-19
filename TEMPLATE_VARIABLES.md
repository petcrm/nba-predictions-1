# Template Variables Reference

This document lists all template variables used throughout the app-template. These variables are replaced by the `setup.sh` wizard or can be manually replaced when customizing the template.

## Project Identity

| Variable | Description | Example | Used In |
|----------|-------------|---------|---------|
| `{{APP_NAME}}` | Application name (lowercase, no spaces) | `my-awesome-app` | package.json, docs.json, README.md, CLAUDE.md |
| `{{APP_DESCRIPTION}}` | Short project description | `A revolutionary pet care app` | package.json, README.md, CLAUDE.md |
| `{{AUTHOR_NAME}}` | Project author name | `John Doe` | package.json |
| `{{AUTHOR_EMAIL}}` | Project author email | `john@example.com` | package.json |

## Project Structure

| Variable | Description | Example | Used In |
|----------|-------------|---------|---------|
| `{{PROJECT_TYPE}}` | monorepo or monolith | `monorepo` | architect.yaml, toolkit.yaml, CLAUDE.md |

## Technology Stack

| Variable | Description | Example | Used In |
|----------|-------------|---------|---------|
| `{{FRONTEND_FRAMEWORK}}` | Frontend framework choice | `Next.js`, `React`, `Vue` | CLAUDE.md, setup scripts |
| `{{API_FRAMEWORK}}` | Backend framework choice | `NestJS`, `Express`, `Fastify` | CLAUDE.md, setup scripts |
| `{{MOBILE_FRAMEWORK}}` | Mobile framework choice | `React Native`, `Flutter` | CLAUDE.md, setup scripts |
| `{{DATABASE_TYPE}}` | Database system | `PostgreSQL`, `MySQL`, `MongoDB` | CLAUDE.md, setup scripts |
| `{{DATABASE_PROVIDER}}` | Database provider/ORM | `Supabase`, `Prisma`, `Drizzle` | CLAUDE.md, setup scripts |
| `{{AUTH_PROVIDER}}` | Authentication provider | `Supabase Auth`, `Auth0`, `NextAuth` | CLAUDE.md, setup scripts |

## Feature Flags

| Variable | Description | Example | Used In |
|----------|-------------|---------|---------|
| `{{MULTI_TENANT}}` | Multi-tenancy enabled | `true`, `false` | RULES.yaml, CLAUDE.md |
| `{{TENANT_ID_FIELD}}` | Tenant ID field name | `tenant_id`, `org_id` | RULES.yaml, CLAUDE.md |
| `{{INCLUDE_OFFLINE}}` | Offline support enabled | `true`, `false` | RULES.yaml |
| `{{INCLUDE_REALTIME}}` | Realtime/WebSocket enabled | `true`, `false` | Configuration files |
| `{{INCLUDE_DOCKER}}` | Docker config included | `true`, `false` | docker-compose.yml |

## Branding

| Variable | Description | Example | Used In |
|----------|-------------|---------|---------|
| `{{PRIMARY_COLOR}}` | Primary brand color (hex) | `#0D9373` | docs.json |
| `{{LIGHT_COLOR}}` | Light brand color (hex) | `#07C983` | docs.json |
| `{{DARK_COLOR}}` | Dark brand color (hex) | `#0D9373` | docs.json |

## Repository & URLs

| Variable | Description | Example | Used In |
|----------|-------------|---------|---------|
| `{{GITHUB_REPO_URL}}` | GitHub repository URL | `https://github.com/user/repo` | docs.json, README.md, .claude/ccpm.config |
| `{{API_ENDPOINT}}` | Production API endpoint | `https://api.example.com` | Environment configs |

## Security Patterns

| Variable | Description | Example | Used In |
|----------|-------------|---------|---------|
| `{{DATABASE_SECURITY_PATTERN}}` | Regex for DB security checks | `supabase.from.*select.*eq` | RULES.yaml |
| `{{TENANT_ID_PATTERN}}` | Regex for tenant scoping | `tenant_id\|tenantId` | RULES.yaml |

## License & Support

| Variable | Description | Example | Used In |
|----------|-------------|---------|---------|
| `{{LICENSE_TYPE}}` | Software license | `MIT`, `Apache-2.0` | README.md, package.json |

## How to Use

### Automatic Replacement (Recommended)

Run the setup wizard:
```bash
./setup.sh
```

The wizard will prompt for values and automatically replace all variables.

### Manual Replacement

Use find and replace in your editor or command line:

```bash
# Using sed (macOS/Linux)
find . -type f -not -path "*/node_modules/*" -not -path "*/.git/*" \
  -exec sed -i 's/{{APP_NAME}}/my-app/g' {} +

# Using PowerShell (Windows)
Get-ChildItem -Recurse -File -Exclude node_modules,.git |
  ForEach-Object {
    (Get-Content $_.FullName) -replace '{{APP_NAME}}', 'my-app' |
    Set-Content $_.FullName
  }
```

### Conditional Variables

Some variables are only used when certain features are enabled:

- `{{TENANT_ID_FIELD}}` - Only used if `{{MULTI_TENANT}} == true`
- `{{MOBILE_FRAMEWORK}}` - Only used if mobile app is included
- `{{DATABASE_SECURITY_PATTERN}}` - Only used if database security rules are enabled

## Adding New Variables

To add new template variables:

1. Add the variable to this documentation
2. Use it in relevant configuration files with `{{VARIABLE_NAME}}` syntax
3. Update `setup.sh` to prompt for the value
4. Add the replacement logic in the `replace_vars()` function

## Validation

After variable replacement, verify:

```bash
# Check for unreplaced variables
grep -r "{{.*}}" . --exclude-dir={node_modules,.git} --exclude="*.md"

# Should return only documentation files
# If it returns config files, some variables weren't replaced
```

## Examples

### Example 1: Simple SaaS Application

```bash
APP_NAME="task-manager"
APP_DESCRIPTION="A collaborative task management application"
PROJECT_TYPE="monolith"
FRONTEND_FRAMEWORK="Next.js"
API_FRAMEWORK="NestJS"
DATABASE_TYPE="PostgreSQL"
DATABASE_PROVIDER="Prisma"
AUTH_PROVIDER="NextAuth"
MULTI_TENANT="false"
```

### Example 2: Multi-tenant E-commerce Platform

```bash
APP_NAME="shop-platform"
APP_DESCRIPTION="Multi-tenant e-commerce platform"
PROJECT_TYPE="monorepo"
FRONTEND_FRAMEWORK="Next.js"
API_FRAMEWORK="NestJS"
MOBILE_FRAMEWORK="React Native"
DATABASE_TYPE="PostgreSQL"
DATABASE_PROVIDER="Prisma"
AUTH_PROVIDER="Auth0"
MULTI_TENANT="true"
TENANT_ID_FIELD="store_id"
```

### Example 3: Offline-first Mobile App

```bash
APP_NAME="field-service"
APP_DESCRIPTION="Offline-first field service application"
PROJECT_TYPE="monorepo"
FRONTEND_FRAMEWORK="React"
API_FRAMEWORK="Express"
MOBILE_FRAMEWORK="React Native"
DATABASE_TYPE="PostgreSQL"
DATABASE_PROVIDER="Supabase"
AUTH_PROVIDER="Supabase Auth"
INCLUDE_OFFLINE="true"
INCLUDE_REALTIME="true"
```

---

**Note:** Always review and test your configuration after variable replacement to ensure everything works correctly.
