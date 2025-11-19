#!/bin/bash

# Template Verification Script
# Checks if all required files and directories are present

set -e

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}╔═══════════════════════════════════════╗${NC}"
echo -e "${BLUE}║   App Template Verification v1.0     ║${NC}"
echo -e "${BLUE}╚═══════════════════════════════════════╝${NC}"
echo ""

ERRORS=0
WARNINGS=0

# Function to check if file exists
check_file() {
    local file="$1"
    local required="$2"

    if [ -f "$file" ]; then
        echo -e "${GREEN}✓${NC} Found: $file"
    else
        if [ "$required" = "true" ]; then
            echo -e "${RED}✗${NC} Missing (required): $file"
            ((ERRORS++))
        else
            echo -e "${YELLOW}!${NC} Missing (optional): $file"
            ((WARNINGS++))
        fi
    fi
}

# Function to check if directory exists
check_dir() {
    local dir="$1"
    local required="$2"

    if [ -d "$dir" ]; then
        echo -e "${GREEN}✓${NC} Found: $dir/"
        # Count files in directory
        local count=$(find "$dir" -type f | wc -l | tr -d ' ')
        echo -e "   ${BLUE}→${NC} Contains $count files"
    else
        if [ "$required" = "true" ]; then
            echo -e "${RED}✗${NC} Missing (required): $dir/"
            ((ERRORS++))
        else
            echo -e "${YELLOW}!${NC} Missing (optional): $dir/"
            ((WARNINGS++))
        fi
    fi
}

# Function to check if file contains template variables
check_template_vars() {
    local file="$1"

    if [ -f "$file" ]; then
        local count=$(grep -o "{{.*}}" "$file" | wc -l | tr -d ' ')
        if [ "$count" -gt 0 ]; then
            echo -e "   ${BLUE}→${NC} Contains $count template variables"
        fi
    fi
}

echo -e "${BLUE}=== Core Configuration Files ===${NC}"
check_file "package.json" "true"
check_template_vars "package.json"
check_file "pnpm-workspace.yaml" "true"
check_file "vitest.config.ts" "true"
check_file ".mcp.json" "true"
check_file ".scaffold.json" "true"
check_file "architect.yaml" "true"
check_file "RULES.yaml" "true"
check_file "toolkit.yaml" "true"
check_file "docs.json" "true"
check_template_vars "docs.json"
check_file ".gitignore" "true"
check_file ".env.template" "true"

echo ""
echo -e "${BLUE}=== Documentation Files ===${NC}"
check_file "README.md" "true"
check_template_vars "README.md"
check_file "CLAUDE.md" "true"
check_template_vars "CLAUDE.md"
check_file "USAGE_GUIDE.md" "true"
check_file "TEMPLATE_VARIABLES.md" "true"
check_file "CHANGELOG.md" "true"

echo ""
echo -e "${BLUE}=== Setup & Scripts ===${NC}"
check_file "setup.sh" "true"
if [ -f "setup.sh" ]; then
    if [ -x "setup.sh" ]; then
        echo -e "   ${GREEN}→${NC} setup.sh is executable"
    else
        echo -e "   ${RED}→${NC} setup.sh is not executable"
        ((WARNINGS++))
    fi
fi
check_file "verify-template.sh" "true"

echo ""
echo -e "${BLUE}=== Directory Structure ===${NC}"
check_dir "apps" "true"
check_dir "packages" "true"
check_dir "templates" "true"
check_dir "openspec" "true"
check_dir "docs" "false"
check_dir "scripts" "true"

echo ""
echo -e "${BLUE}=== AI Tooling ===${NC}"
check_dir ".claude" "true"
check_dir ".claude/agents" "true"
check_dir ".claude/commands" "true"
check_dir ".claude/scripts" "true"
check_dir ".claude/rules" "true"
check_dir ".claude/context" "false"

echo ""
echo -e "${BLUE}=== Workflow Systems ===${NC}"
check_dir ".ab-method" "true"
check_dir "openspec" "true"

echo ""
echo -e "${BLUE}=== CI/CD ===${NC}"
check_dir ".github" "true"
check_dir ".github/workflows" "true"
check_dir ".husky" "true"

echo ""
echo -e "${BLUE}=== Verification of Key Files Content ===${NC}"

# Check if setup.sh has the wizard functionality
if [ -f "setup.sh" ]; then
    if grep -q "Setup Wizard" setup.sh; then
        echo -e "${GREEN}✓${NC} setup.sh contains wizard code"
    else
        echo -e "${RED}✗${NC} setup.sh missing wizard code"
        ((ERRORS++))
    fi
fi

# Check if package.json has required scripts
if [ -f "package.json" ]; then
    required_scripts=("test" "docs:generate" "docs:check")
    for script in "${required_scripts[@]}"; do
        if grep -q "\"$script\"" package.json; then
            echo -e "${GREEN}✓${NC} package.json has '$script' script"
        else
            echo -e "${RED}✗${NC} package.json missing '$script' script"
            ((ERRORS++))
        fi
    done
fi

# Check if RULES.yaml has required rules
if [ -f "RULES.yaml" ]; then
    required_rules=("test-coverage" "typed-apis")
    for rule in "${required_rules[@]}"; do
        if grep -q "id: $rule" RULES.yaml; then
            echo -e "${GREEN}✓${NC} RULES.yaml has '$rule' rule"
        else
            echo -e "${RED}✗${NC} RULES.yaml missing '$rule' rule"
            ((ERRORS++))
        fi
    done
fi

# Check for template variables that should be replaced
echo ""
echo -e "${BLUE}=== Template Variables Check ===${NC}"
template_files=("package.json" "docs.json" "README.md" "CLAUDE.md")
for file in "${template_files[@]}"; do
    if [ -f "$file" ]; then
        var_count=$(grep -o "{{.*}}" "$file" | wc -l | tr -d ' ')
        if [ "$var_count" -gt 0 ]; then
            echo -e "${GREEN}✓${NC} $file: $var_count template variables (ready for setup)"
        else
            echo -e "${YELLOW}!${NC} $file: No template variables (already configured?)"
        fi
    fi
done

echo ""
echo -e "${BLUE}═══════════════════════════════════════${NC}"
echo -e "${BLUE}   Verification Results${NC}"
echo -e "${BLUE}═══════════════════════════════════════${NC}"

if [ $ERRORS -eq 0 ]; then
    echo -e "${GREEN}✓ All required components present!${NC}"
else
    echo -e "${RED}✗ Found $ERRORS critical issues${NC}"
fi

if [ $WARNINGS -gt 0 ]; then
    echo -e "${YELLOW}! Found $WARNINGS warnings${NC}"
fi

echo ""

if [ $ERRORS -eq 0 ]; then
    echo -e "${GREEN}Template is ready to use!${NC}"
    echo ""
    echo "Next steps:"
    echo "  1. Run: ${BLUE}./setup.sh${NC}"
    echo "  2. Review generated configuration"
    echo "  3. Run: ${BLUE}pnpm install${NC}"
    echo "  4. Run: ${BLUE}pnpm test${NC}"
    exit 0
else
    echo -e "${RED}Template has critical issues. Please fix them before proceeding.${NC}"
    exit 1
fi
