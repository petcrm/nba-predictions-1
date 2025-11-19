---
description: "Automatically generate comprehensive documentation from recent code changes"
allowed-tools: [Read, Glob, Grep, Bash, Write, Edit]
argument-hint: "[feature-name or file-path]"
---

# Auto-Document Command

Automatically generate and update comprehensive documentation based on recent code changes.

## Pre-Execution Context Gathering

!git diff --cached --name-status
!git status --short
!git log -1 --oneline

## Usage

```bash
/auto-document                    # Document all recent changes
/auto-document user-authentication  # Document specific feature
/auto-document src/api/pets.ts     # Document specific file
```

## Workflow

When invoked, follow this systematic approach:

### 1. Analyze Changes & Scope

**If $ARGUMENTS provided:**
- Focus documentation on the specified feature or file path
- Use Grep to find related files and dependencies
- Check git history for context: `git log --oneline --all -- $ARGUMENTS`

**If no arguments:**
- Review all uncommitted and recently committed changes
- Identify modified features, APIs, and components
- Determine breaking changes, new features, and fixes

**Key questions to answer:**
- What changed? (features, APIs, schemas, UI components)
- Why did it change? (check commit messages, comments)
- Who is affected? (developers, end-users, integrators)
- What documentation types are needed?

### 2. Identify Required Documentation Types

Based on changes detected, determine which documentation to generate:

- **API changes** → OpenAPI/Swagger specs in `docs/api/`
- **Component changes** → Component docs (JSDoc/TSDoc inline + external examples)
- **Architecture decisions** → ADR in `docs/architecture/`
- **User-facing features** → User guides in `docs/guides/`
- **Breaking changes** → Migration guide in `docs/migrations/`
- **Configuration changes** → Update README.md and relevant config docs
- **Dependencies/packages** → Update CHANGELOG.md

### 3. Check Existing Documentation Patterns

Before generating new docs:
- Read existing files in target directories to match style and format
- Use Glob to find similar documentation: `docs/**/*.md`
- Follow existing conventions (headers, code examples, tone)
- Identify gaps in current documentation that should be filled

### 4. Generate Documentation

Create or update documentation following these standards:

#### API Documentation (`docs/api/`)
- OpenAPI 3.0 specification format
- Include request/response examples
- Document error codes and handling
- Add authentication requirements
- Provide code samples in TypeScript/JavaScript

#### User Guides (`docs/guides/`)
- Problem-solution format
- Step-by-step instructions with code examples
- Screenshots or diagrams where helpful (note locations for future addition)
- Common pitfalls and troubleshooting
- Related guides cross-referenced

#### Architecture Decision Records (`docs/architecture/`)
- Follow ADR template (Title, Status, Context, Decision, Consequences)
- Number sequentially (check existing ADRs)
- Link to related ADRs
- Include implementation notes

#### README.md Updates
- Quick start guide reflects current state
- Installation steps are accurate
- Links to detailed documentation
- Version compatibility noted

#### CHANGELOG.md
- Follow [Keep a Changelog](https://keepachangelog.com/) format
- Categorize: Added, Changed, Deprecated, Removed, Fixed, Security
- User-facing language (not internal implementation details)
- Link to relevant issues/PRs if applicable

### 5. Handle Directory Structure

**Ensure directories exist** - create if missing:
```bash
docs/
├── api/          # Technical API documentation
├── guides/       # User guides and tutorials
├── architecture/ # ADRs and design docs
└── migrations/   # Breaking change guides
```

### 6. Generate Migration Guides (if breaking changes detected)

When breaking changes are found:
1. Create migration guide: `docs/migrations/v{version}-migration.md`
2. Include:
   - What changed and why
   - Before/after code examples
   - Step-by-step upgrade instructions
   - Common migration issues and solutions
   - Estimated migration time/complexity
   - Support contact information

### 7. Update Cross-References

Ensure documentation consistency:
- Link new docs from README.md table of contents
- Update related documentation with cross-references
- Add links in CHANGELOG.md to detailed docs
- Verify all internal links are valid

### 8. Report Results

Provide summary of documentation changes:
```markdown
## Documentation Generated

### Created
- `docs/api/pets-api.md` - Pet management endpoints
- `docs/guides/user-authentication.md` - Authentication setup guide

### Updated
- `README.md:45` - Added authentication section
- `CHANGELOG.md:12` - Added v2.1.0 changes

### Recommendations
- Add diagram for authentication flow
- Consider video tutorial for onboarding
- Schedule review of outdated ADRs in docs/architecture/
```

## Best Practices

- **Match existing style** - Read current docs before generating new ones
- **User-first language** - Write for the intended audience (developers vs end-users)
- **Code examples** - Always include working, tested examples
- **Maintain searchability** - Use clear headings and keywords
- **Version awareness** - Note which version documentation applies to
- **Don't over-document** - Focus on what users actually need to know

## Examples

**Document new authentication feature:**
```bash
/auto-document user-authentication
```

**Document API changes in specific file:**
```bash
/auto-document src/api/pets.ts
```

**Document all recent changes before commit:**
```bash
git add .
/auto-document
git commit -m "feat: add authentication system"
```

## Integration with Workflow

This command works best when:
- Run after completing a feature but before committing
- Used with descriptive arguments for focused documentation
- Combined with code review to ensure docs match implementation
- Part of pre-PR checklist to maintain documentation currency