#!/usr/bin/env bash

# Claude Code Advanced Patterns - Intelligent Installer
# Installs agents, commands, and hooks to ~/.claude/ with smart update detection

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
CLAUDE_DIR="$HOME/.claude"
BACKUP_DIR="$CLAUDE_DIR/backups"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Counters
INSTALLED_COUNT=0
UPDATED_COUNT=0
SKIPPED_COUNT=0
BACKED_UP_COUNT=0

# Functions
print_header() {
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${BLUE}  Claude Code Advanced Patterns - Intelligent Installer${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
}

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}⚠${NC} $1"
}

print_info() {
    echo -e "${BLUE}ℹ${NC} $1"
}

# Check prerequisites
check_prerequisites() {
    print_info "Checking prerequisites..."

    if ! command -v claude &> /dev/null; then
        print_error "Claude Code CLI not found"
        echo ""
        echo "Please install Claude Code first:"
        echo "  npm install -g @anthropic-ai/claude-code"
        echo "  OR"
        echo "  curl -fsSL claude.ai/install.sh | bash"
        echo ""
        exit 1
    fi

    local claude_version=$(claude --version 2>&1 || echo "unknown")
    print_success "Claude Code CLI found: $claude_version"
    echo ""
}

# Create backup of existing installation
create_backup() {
    local component=$1
    local target_dir="$CLAUDE_DIR/$component"

    if [ -d "$target_dir" ] && [ "$(ls -A $target_dir 2>/dev/null)" ]; then
        local backup_path="$BACKUP_DIR/$TIMESTAMP/$component"
        mkdir -p "$backup_path"

        cp -r "$target_dir"/* "$backup_path/" 2>/dev/null || true

        if [ "$(ls -A $backup_path 2>/dev/null)" ]; then
            BACKED_UP_COUNT=$((BACKED_UP_COUNT + 1))
            return 0
        fi
    fi

    return 1
}

# Check if file needs update (content differs)
needs_update() {
    local source=$1
    local target=$2

    if [ ! -f "$target" ]; then
        return 0  # New file, needs installation
    fi

    # Compare file contents
    if ! cmp -s "$source" "$target"; then
        return 0  # Files differ, needs update
    fi

    return 1  # Files identical, skip
}

# Install or update a single file
install_file() {
    local source=$1
    local target=$2
    local relative_path=$3

    # Create target directory if needed
    mkdir -p "$(dirname "$target")"

    if [ ! -f "$target" ]; then
        # New installation
        cp "$source" "$target"
        print_success "Installed: $relative_path"
        INSTALLED_COUNT=$((INSTALLED_COUNT + 1))
    elif needs_update "$source" "$target"; then
        # Update needed
        cp "$source" "$target"
        print_warning "Updated: $relative_path"
        UPDATED_COUNT=$((UPDATED_COUNT + 1))
    else
        # Skip identical file
        SKIPPED_COUNT=$((SKIPPED_COUNT + 1))
    fi
}

# Install component (agents, commands, or hooks)
install_component() {
    local component=$1
    local source_dir="$SCRIPT_DIR/$component"
    local target_dir="$CLAUDE_DIR/$component"

    if [ ! -d "$source_dir" ]; then
        print_warning "Directory not found: $component"
        return
    fi

    print_info "Processing $component..."

    # Check if backup is needed
    if create_backup "$component"; then
        print_info "Backup created: $BACKUP_DIR/$TIMESTAMP/$component"
    fi

    # Find all files and install them
    while IFS= read -r -d '' file; do
        local relative_path="${file#$source_dir/}"
        local target_file="$target_dir/$relative_path"
        install_file "$file" "$target_file" "$relative_path"
    done < <(find "$source_dir" -type f \( -name "*.md" -o -name "*.json" -o -name "*.py" -o -name "*.sh" \) -print0)

    echo ""
}

# Verify installation
verify_installation() {
    print_info "Verifying installation..."
    echo ""

    local all_good=true

    # Check agents
    if [ -d "$CLAUDE_DIR/agents" ] && [ "$(ls -A $CLAUDE_DIR/agents/*.md 2>/dev/null | wc -l)" -gt 0 ]; then
        local agent_count=$(ls -1 $CLAUDE_DIR/agents/*.md 2>/dev/null | wc -l)
        print_success "Agents installed: $agent_count"
    else
        print_error "No agents found"
        all_good=false
    fi

    # Check commands
    if [ -d "$CLAUDE_DIR/commands" ] && [ "$(find $CLAUDE_DIR/commands -name "*.md" 2>/dev/null | wc -l)" -gt 0 ]; then
        local command_count=$(find $CLAUDE_DIR/commands -name "*.md" 2>/dev/null | wc -l)
        print_success "Commands installed: $command_count"
    else
        print_error "No commands found"
        all_good=false
    fi

    # Check generator commands specifically
    if [ -f "$CLAUDE_DIR/commands/generate/generate-agent.md" ]; then
        print_success "Generator commands: /generate:agent, /generate:command, /generate:hook"
    else
        print_warning "Generator commands not found"
    fi

    # Check hooks
    if [ -d "$CLAUDE_DIR/hooks" ] && [ "$(ls -A $CLAUDE_DIR/hooks/*.json 2>/dev/null | wc -l)" -gt 0 ]; then
        local hook_count=$(ls -1 $CLAUDE_DIR/hooks/*.json 2>/dev/null | wc -l)
        print_success "Hooks installed: $hook_count"
    else
        print_warning "No hooks installed (optional)"
    fi

    echo ""

    if [ "$all_good" = true ]; then
        print_success "Installation verified successfully!"
    else
        print_error "Some components failed verification"
        return 1
    fi
}

# Show usage examples
show_examples() {
    echo ""
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${BLUE}  Quick Start Examples${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
    echo -e "${GREEN}Using Pre-Built Agents:${NC}"
    echo "  @security-reviewer              # Security vulnerability scan"
    echo "  @test-generator                 # Generate test suites"
    echo "  @architect                      # Architecture design"
    echo ""
    echo -e "${GREEN}Using Pre-Built Commands:${NC}"
    echo "  /docs:docs-create \"topic\"       # Create documentation"
    echo "  /epcc:epcc-explore \"feature\"    # Explore codebase"
    echo "  /security-scan                  # Security audit"
    echo ""
    echo -e "${GREEN}Create Your Own Components:${NC}"
    echo "  /generate:agent \"name\" \"description\""
    echo "  /generate:command \"name\" \"description\""
    echo "  /generate:hook \"name\" \"PreCommit\""
    echo ""
    echo -e "${GREEN}Example Workflow:${NC}"
    echo "  cd your-project/"
    echo "  /generate:agent \"terraform-pro\" \"Terraform expert agent\""
    echo "  /generate:command \"tf-audit\" \"Terraform security audit\""
    echo "  @terraform-pro                  # Use your custom agent"
    echo "  /tf-audit ./infrastructure      # Use your custom command"
    echo ""
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
    echo "For more information:"
    echo "  • Documentation: commands/generate/README.md"
    echo "  • Repository: https://github.com/aws-samples/anthropic-on-aws"
    echo "  • Issues: https://github.com/aws-samples/anthropic-on-aws/issues"
    echo ""
}

# Show summary
show_summary() {
    echo ""
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${BLUE}  Installation Summary${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
    echo -e "  ${GREEN}Installed:${NC} $INSTALLED_COUNT new files"
    echo -e "  ${YELLOW}Updated:${NC}   $UPDATED_COUNT modified files"
    echo -e "  ${BLUE}Skipped:${NC}   $SKIPPED_COUNT unchanged files"

    if [ $BACKED_UP_COUNT -gt 0 ]; then
        echo -e "  ${BLUE}Backed up:${NC} $BACKED_UP_COUNT components to $BACKUP_DIR/$TIMESTAMP"
    fi

    echo ""
}

# Rollback to previous backup
rollback() {
    echo -e "${YELLOW}Rolling back to previous installation...${NC}"
    echo ""

    if [ ! -d "$BACKUP_DIR" ]; then
        print_error "No backups found"
        return 1
    fi

    local latest_backup=$(ls -t "$BACKUP_DIR" | head -1)

    if [ -z "$latest_backup" ]; then
        print_error "No backups found"
        return 1
    fi

    print_info "Found backup: $latest_backup"

    for component in agents commands hooks; do
        if [ -d "$BACKUP_DIR/$latest_backup/$component" ]; then
            rm -rf "$CLAUDE_DIR/$component"
            cp -r "$BACKUP_DIR/$latest_backup/$component" "$CLAUDE_DIR/$component"
            print_success "Restored: $component"
        fi
    done

    echo ""
    print_success "Rollback completed"
}

# Main installation flow
main() {
    # Parse arguments
    case "${1:-}" in
        --rollback)
            print_header
            rollback
            exit 0
            ;;
        --dry-run)
            print_header
            echo -e "${YELLOW}DRY RUN MODE - No changes will be made${NC}"
            echo ""
            # TODO: Implement dry-run logic
            print_warning "Dry-run mode not yet implemented"
            exit 0
            ;;
        --uninstall)
            print_header
            echo -e "${RED}Uninstalling Claude Code Advanced Patterns...${NC}"
            echo ""
            create_backup "agents"
            create_backup "commands"
            create_backup "hooks"
            rm -rf "$CLAUDE_DIR/agents" "$CLAUDE_DIR/commands" "$CLAUDE_DIR/hooks"
            print_success "Uninstalled (backup created)"
            exit 0
            ;;
        --help|-h)
            echo "Claude Code Advanced Patterns - Installer"
            echo ""
            echo "Usage: $0 [OPTIONS]"
            echo ""
            echo "Options:"
            echo "  (no args)    Install or update components intelligently"
            echo "  --rollback   Restore from latest backup"
            echo "  --dry-run    Show what would be done without making changes"
            echo "  --uninstall  Remove installation (creates backup)"
            echo "  --help, -h   Show this help message"
            echo ""
            exit 0
            ;;
    esac

    print_header

    # Run installation
    check_prerequisites

    print_info "Installation directory: $CLAUDE_DIR"
    echo ""

    # Detect if this is an update or fresh install
    if [ -d "$CLAUDE_DIR/agents" ] || [ -d "$CLAUDE_DIR/commands" ]; then
        print_info "Existing installation detected - will update intelligently"
        echo ""
    else
        print_info "Fresh installation"
        echo ""
    fi

    # Install components
    install_component "agents"
    install_component "commands"
    install_component "hooks"

    # Verify
    if verify_installation; then
        show_summary
        show_examples

        echo -e "${GREEN}Installation completed successfully!${NC}"
        echo ""
    else
        show_summary
        echo ""
        print_error "Installation completed with warnings"
        echo ""
        echo "To rollback: $0 --rollback"
        echo ""
        exit 1
    fi
}

# Run main function
main "$@"
