#!/bin/bash

# App Template Setup Wizard
# Interactive configuration script for initializing a new project from this template

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}╔═══════════════════════════════════════╗${NC}"
echo -e "${BLUE}║   App Template Setup Wizard v1.0     ║${NC}"
echo -e "${BLUE}╚═══════════════════════════════════════╝${NC}"
echo ""

# Function to prompt for input with default value
prompt() {
    local prompt_text="$1"
    local default_value="$2"
    local var_name="$3"

    if [ -n "$default_value" ]; then
        read -p "$(echo -e ${GREEN}${prompt_text}${NC} [${default_value}]: )" input
        eval "$var_name=\"\${input:-$default_value}\""
    else
        read -p "$(echo -e ${GREEN}${prompt_text}${NC}: )" input
        eval "$var_name=\"$input\""
    fi
}

# Function to prompt for yes/no with default
confirm() {
    local prompt_text="$1"
    local default="$2"

    if [ "$default" = "y" ]; then
        read -p "$(echo -e ${GREEN}${prompt_text}${NC} [Y/n]: )" response
        response=${response:-y}
    else
        read -p "$(echo -e ${GREEN}${prompt_text}${NC} [y/N]: )" response
        response=${response:-n}
    fi

    [[ "$response" =~ ^[Yy]$ ]]
}

# Function to select from options
select_option() {
    local prompt_text="$1"
    shift
    local options=("$@")

    echo -e "${GREEN}${prompt_text}${NC}"
    PS3="Select (1-${#options[@]}): "
    select opt in "${options[@]}"; do
        if [ -n "$opt" ]; then
            echo "$opt"
            break
        fi
    done
}

echo -e "${YELLOW}This wizard will help you configure your new application.${NC}"
echo ""

# === BASIC PROJECT INFO ===
echo -e "${BLUE}=== Basic Project Information ===${NC}"
prompt "Application name (lowercase, no spaces)" "my-app" APP_NAME
prompt "Application description" "My awesome application" APP_DESCRIPTION
prompt "Author name" "$(git config user.name 2>/dev/null || echo '')" AUTHOR_NAME
prompt "Author email" "$(git config user.email 2>/dev/null || echo '')" AUTHOR_EMAIL

echo ""

# === PROJECT TYPE ===
echo -e "${BLUE}=== Project Structure ===${NC}"
PROJECT_TYPE=$(select_option "Select project type:" "Monorepo (multiple apps)" "Monolith (single app)")
case "$PROJECT_TYPE" in
    *Monorepo*)
        PROJECT_TYPE="monorepo"
        echo -e "${YELLOW}Monorepo structure selected (apps/, packages/)${NC}"
        ;;
    *Monolith*)
        PROJECT_TYPE="monolith"
        echo -e "${YELLOW}Monolith structure selected (src/)${NC}"
        ;;
esac

echo ""

# === TECHNOLOGY STACK ===
echo -e "${BLUE}=== Technology Stack ===${NC}"

if confirm "Include web application (Next.js, React, etc.)?" "y"; then
    INCLUDE_WEB="true"
    FRONTEND_FRAMEWORK=$(select_option "Select frontend framework:" "Next.js" "React" "Vue" "Svelte")
else
    INCLUDE_WEB="false"
    FRONTEND_FRAMEWORK=""
fi

if confirm "Include backend API?" "y"; then
    INCLUDE_API="true"
    API_FRAMEWORK=$(select_option "Select backend framework:" "NestJS" "Express" "Fastify" "Hono")
else
    INCLUDE_API="false"
    API_FRAMEWORK=""
fi

if confirm "Include mobile application?" "n"; then
    INCLUDE_MOBILE="true"
    MOBILE_FRAMEWORK=$(select_option "Select mobile framework:" "React Native" "Flutter" "Capacitor")
else
    INCLUDE_MOBILE="false"
    MOBILE_FRAMEWORK=""
fi

echo ""

# === DATABASE ===
echo -e "${BLUE}=== Database Configuration ===${NC}"
if confirm "Include database?" "y"; then
    INCLUDE_DATABASE="true"
    DATABASE_TYPE=$(select_option "Select database type:" "PostgreSQL" "MySQL" "MongoDB" "SQLite")
    DATABASE_PROVIDER=$(select_option "Select database provider/ORM:" "Supabase" "Prisma" "Drizzle" "TypeORM" "Raw SQL")

    if confirm "Enable multi-tenancy support?" "n"; then
        MULTI_TENANT="true"
        prompt "Tenant ID field name" "tenant_id" TENANT_ID_FIELD
    else
        MULTI_TENANT="false"
        TENANT_ID_FIELD=""
    fi
else
    INCLUDE_DATABASE="false"
    DATABASE_TYPE=""
    DATABASE_PROVIDER=""
    MULTI_TENANT="false"
fi

echo ""

# === AUTHENTICATION ===
echo -e "${BLUE}=== Authentication ===${NC}"
if confirm "Include authentication?" "y"; then
    INCLUDE_AUTH="true"
    AUTH_PROVIDER=$(select_option "Select authentication provider:" "Supabase Auth" "Auth0" "NextAuth" "Clerk" "Custom")
else
    INCLUDE_AUTH="false"
    AUTH_PROVIDER=""
fi

echo ""

# === FEATURES ===
echo -e "${BLUE}=== Additional Features ===${NC}"
INCLUDE_OFFLINE=$(confirm "Include offline-first support?" "n" && echo "true" || echo "false")
INCLUDE_REALTIME=$(confirm "Include realtime/websocket support?" "n" && echo "true" || echo "false")
INCLUDE_DOCKER=$(confirm "Include Docker configuration?" "y" && echo "true" || echo "false")

echo ""

# === DOCUMENTATION ===
echo -e "${BLUE}=== Documentation & UI ===${NC}"
prompt "Primary brand color (hex)" "#0D9373" PRIMARY_COLOR
prompt "Light brand color (hex)" "#07C983" LIGHT_COLOR
prompt "Dark brand color (hex)" "#0D9373" DARK_COLOR

if confirm "Set up GitHub repository?" "y"; then
    prompt "GitHub repository URL" "" GITHUB_REPO_URL
else
    GITHUB_REPO_URL=""
fi

echo ""
echo -e "${YELLOW}=== Configuration Summary ===${NC}"
echo -e "${BLUE}Project:${NC} $APP_NAME - $APP_DESCRIPTION"
echo -e "${BLUE}Type:${NC} $PROJECT_TYPE"
echo -e "${BLUE}Frontend:${NC} ${FRONTEND_FRAMEWORK:-None}"
echo -e "${BLUE}Backend:${NC} ${API_FRAMEWORK:-None}"
echo -e "${BLUE}Mobile:${NC} ${MOBILE_FRAMEWORK:-None}"
echo -e "${BLUE}Database:${NC} ${DATABASE_TYPE:-None} (${DATABASE_PROVIDER:-N/A})"
echo -e "${BLUE}Auth:${NC} ${AUTH_PROVIDER:-None}"
echo -e "${BLUE}Features:${NC} Offline=$INCLUDE_OFFLINE, Realtime=$INCLUDE_REALTIME, Docker=$INCLUDE_DOCKER"
echo ""

if ! confirm "Proceed with setup?" "y"; then
    echo -e "${RED}Setup cancelled.${NC}"
    exit 1
fi

echo ""
echo -e "${YELLOW}Configuring project...${NC}"

# === APPLY CONFIGURATION ===

# Function to replace template variables in a file
replace_vars() {
    local file="$1"
    if [ -f "$file" ]; then
        sed -i.bak \
            -e "s|{{APP_NAME}}|$APP_NAME|g" \
            -e "s|{{APP_DESCRIPTION}}|$APP_DESCRIPTION|g" \
            -e "s|{{AUTHOR_NAME}}|$AUTHOR_NAME|g" \
            -e "s|{{AUTHOR_EMAIL}}|$AUTHOR_EMAIL|g" \
            -e "s|{{PROJECT_TYPE}}|$PROJECT_TYPE|g" \
            -e "s|{{FRONTEND_FRAMEWORK}}|$FRONTEND_FRAMEWORK|g" \
            -e "s|{{API_FRAMEWORK}}|$API_FRAMEWORK|g" \
            -e "s|{{MOBILE_FRAMEWORK}}|$MOBILE_FRAMEWORK|g" \
            -e "s|{{DATABASE_TYPE}}|$DATABASE_TYPE|g" \
            -e "s|{{DATABASE_PROVIDER}}|$DATABASE_PROVIDER|g" \
            -e "s|{{AUTH_PROVIDER}}|$AUTH_PROVIDER|g" \
            -e "s|{{TENANT_ID_FIELD}}|$TENANT_ID_FIELD|g" \
            -e "s|{{PRIMARY_COLOR}}|$PRIMARY_COLOR|g" \
            -e "s|{{LIGHT_COLOR}}|$LIGHT_COLOR|g" \
            -e "s|{{DARK_COLOR}}|$DARK_COLOR|g" \
            -e "s|{{GITHUB_REPO_URL}}|$GITHUB_REPO_URL|g" \
            "$file"
        rm -f "${file}.bak"
    fi
}

# Replace variables in configuration files
echo "Updating configuration files..."
replace_vars "package.json"
replace_vars "docs.json"
replace_vars "RULES.yaml"
replace_vars "README.md"
replace_vars ".claude/ccpm.config"

# Update RULES.yaml based on features
if [ "$MULTI_TENANT" = "true" ]; then
    sed -i.bak "s|enabled: false  # Set to true if your app is multi-tenant|enabled: true|g" RULES.yaml
    sed -i.bak "s|{{TENANT_ID_PATTERN}}|${TENANT_ID_FIELD}|g" RULES.yaml
    rm -f RULES.yaml.bak
fi

if [ "$INCLUDE_OFFLINE" = "true" ]; then
    sed -i.bak "s|enabled: false  # Set to true if your app requires offline support|enabled: true|g" RULES.yaml
    rm -f RULES.yaml.bak
fi

# Update architect.yaml
if [ -f "architect.yaml" ]; then
    sed -i.bak "s|projectType: monorepo|projectType: $PROJECT_TYPE|g" architect.yaml
    rm -f architect.yaml.bak
fi

# Update toolkit.yaml
if [ -f "toolkit.yaml" ]; then
    sed -i.bak "s|projectType: monolith|projectType: $PROJECT_TYPE|g" toolkit.yaml
    rm -f toolkit.yaml.bak
fi

echo ""
echo -e "${GREEN}✓ Configuration files updated${NC}"

# === INSTALL DEPENDENCIES ===
if confirm "Install dependencies now?" "y"; then
    echo "Installing dependencies with pnpm..."
    pnpm install
    echo -e "${GREEN}✓ Dependencies installed${NC}"
fi

# === INITIALIZE GIT ===
if [ -n "$GITHUB_REPO_URL" ] && confirm "Initialize git repository?" "y"; then
    if [ ! -d ".git" ]; then
        git init
    fi
    git remote add origin "$GITHUB_REPO_URL" 2>/dev/null || git remote set-url origin "$GITHUB_REPO_URL"
    echo -e "${GREEN}✓ Git repository configured${NC}"
fi

# === SETUP HUSKY ===
if [ -d ".husky" ] && command -v pnpm &> /dev/null; then
    if confirm "Initialize git hooks (Husky)?" "y"; then
        pnpm prepare
        echo -e "${GREEN}✓ Git hooks initialized${NC}"
    fi
fi

echo ""
echo -e "${GREEN}╔═══════════════════════════════════════╗${NC}"
echo -e "${GREEN}║   Setup Complete! 🎉                 ║${NC}"
echo -e "${GREEN}╚═══════════════════════════════════════╝${NC}"
echo ""
echo -e "${YELLOW}Next steps:${NC}"
echo "  1. Review and customize configuration files"
echo "  2. Update README.md with project-specific information"
echo "  3. Customize .claude/agents/ for your domain"
echo "  4. Update templates/templates/ with your scaffolds"
echo "  5. Configure CI/CD in .github/workflows/"
echo "  6. Run: ${BLUE}pnpm test${NC} to verify setup"
echo ""
echo -e "${YELLOW}Documentation:${NC}"
echo "  - Read CLAUDE.md for AI assistant guidelines"
echo "  - Read RULES.yaml for development rules"
echo "  - Read architect.yaml for architecture patterns"
echo ""
echo -e "${GREEN}Happy coding! 🚀${NC}"
