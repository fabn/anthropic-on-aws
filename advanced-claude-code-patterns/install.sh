#!/usr/bin/env bash

# Claude Code Advanced Patterns - Flexible Installer
# Installs agents and commands globally or to a specific project with Bedrock support

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INSTALL_MODE=""  # "global" or "project"
PROJECT_PATH=""
USE_BEDROCK=false
ENABLE_OPUS=false

# Counters
INSTALLED_COUNT=0
UPDATED_COUNT=0

# Functions
print_header() {
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${BLUE}  Claude Code Advanced Patterns - Installer${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
}

print_success() { echo -e "${GREEN}✓${NC} $1"; }
print_error() { echo -e "${RED}✗${NC} $1"; }
print_warning() { echo -e "${YELLOW}⚠${NC} $1"; }
print_info() { echo -e "${BLUE}ℹ${NC} $1"; }

show_usage() {
    echo "Usage: $0 [--global | --project <path>] [OPTIONS]"
    echo ""
    echo "Installation Mode (required, mutually exclusive):"
    echo "  --global              Install globally to ~/.claude/"
    echo "  --project <path>      Install to specific project at <path>/.claude/"
    echo ""
    echo "Options:"
    echo "  --bedrock             Use AWS Bedrock model IDs (EU regions)"
    echo "  --enable-opus         Enable Opus model (default: false, uses Sonnet 4.5 instead)"
    echo "  --help, -h            Show this help message"
    echo ""
    echo "Examples:"
    echo ""
    echo "  # Install globally with Anthropic API"
    echo "  $0 --global"
    echo ""
    echo "  # Install globally with Bedrock support (EU regions)"
    echo "  $0 --global --bedrock"
    echo ""
    echo "  # Install to current project with Anthropic API"
    echo "  $0 --project ."
    echo ""
    echo "  # Install to specific project with Bedrock"
    echo "  $0 --project /path/to/project --bedrock"
    echo ""
    echo "  # Install with Bedrock + enable Opus (higher cost, maximum performance)"
    echo "  $0 --global --bedrock --enable-opus"
    echo "  $0 --project . --bedrock --enable-opus"
    echo ""
    echo "💡 Note: Configure model IDs in your settings.json."
    echo "   See README.md for detailed configuration examples."
    echo ""
    echo "💡 Pricing Tip: By default, Opus agents use Sonnet for ~70% cost reduction."
    echo "   Use --enable-opus only when maximum performance is required."
    echo ""
}

# Transform model in agent file content (opus -> sonnet when ENABLE_OPUS=false)
transform_agent_model() {
    local content="$1"

    # Only transform if ENABLE_OPUS is false and it's an agent file with model: opus
    if [ "$ENABLE_OPUS" = false ] && echo "$content" | grep -q "^model: opus"; then
        content=$(echo "$content" | sed 's/^model: opus/model: sonnet/')
    fi

    echo "$content"
}

# Install single file
install_file() {
    local source="$1"
    local target="$2"
    local relative_path="$3"

    mkdir -p "$(dirname "$target")"

    # Read and potentially transform content for agent files
    if [[ "$source" == */agents/*.md ]]; then
        local content=$(cat "$source")
        content=$(transform_agent_model "$content")
        echo "$content" > "$target"
    else
        # Copy non-agent files directly
        cp "$source" "$target"
    fi

    if [ ! -f "$target.original" ]; then
        print_success "Installed: $relative_path"
        INSTALLED_COUNT=$((INSTALLED_COUNT + 1))
    else
        print_warning "Updated: $relative_path"
        UPDATED_COUNT=$((UPDATED_COUNT + 1))
    fi
}

# Install component (agents or commands)
install_component() {
    local component="$1"
    local target_base_dir="$2"
    local source_dir="$SCRIPT_DIR/$component"
    local target_dir="$target_base_dir/$component"

    if [ ! -d "$source_dir" ]; then
        print_warning "Directory not found: $component"
        return
    fi

    print_info "Installing $component..."

    # Find and install all files
    while IFS= read -r -d '' file; do
        local relative_path="${file#$source_dir/}"
        local target_file="$target_dir/$relative_path"
        install_file "$file" "$target_file" "$relative_path"
    done < <(find "$source_dir" -type f \( -name "*.md" -o -name "*.json" -o -name "*.py" -o -name "*.sh" \) -print0)

    echo ""
}

# Verify installation
verify_installation() {
    local target_dir="$1"

    print_info "Verifying installation..."
    echo ""

    local all_good=true

    if [ -d "$target_dir/agents" ] && [ "$(ls -A $target_dir/agents/*.md 2>/dev/null | wc -l)" -gt 0 ]; then
        local agent_count=$(ls -1 $target_dir/agents/*.md 2>/dev/null | wc -l)
        print_success "Agents installed: $agent_count"
    else
        print_error "No agents found"
        all_good=false
    fi

    if [ -d "$target_dir/commands" ] && [ "$(find $target_dir/commands -name "*.md" 2>/dev/null | wc -l)" -gt 0 ]; then
        local command_count=$(find $target_dir/commands -name "*.md" 2>/dev/null | wc -l)
        print_success "Commands installed: $command_count"
    else
        print_error "No commands found"
        all_good=false
    fi

    echo ""

    if [ "$all_good" = true ]; then
        print_success "Installation verified successfully!"
        return 0
    else
        print_error "Some components failed verification"
        return 1
    fi
}

# Show summary
show_summary() {
    local target_dir="$1"

    echo ""
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${BLUE}  Installation Summary${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
    echo -e "  ${GREEN}Mode:${NC}       $([ "$INSTALL_MODE" = "global" ] && echo "Global installation" || echo "Project-specific installation")"
    echo -e "  ${GREEN}Location:${NC}   $target_dir"
    echo -e "  ${GREEN}Bedrock:${NC}    $([ "$USE_BEDROCK" = true ] && echo "Enabled (EU regions)" || echo "Disabled (Anthropic API)")"
    echo -e "  ${GREEN}Opus:${NC}       $([ "$ENABLE_OPUS" = true ] && echo "Enabled" || echo "Disabled (using Sonnet 4.5)")"
    echo ""
    echo -e "  ${GREEN}Installed:${NC}  $INSTALLED_COUNT new files"
    if [ $UPDATED_COUNT -gt 0 ]; then
        echo -e "  ${YELLOW}Updated:${NC}    $UPDATED_COUNT modified files"
    fi
    echo ""
}

# Main installation flow
main() {
    # Parse arguments
    while [[ $# -gt 0 ]]; do
        case $1 in
            --help|-h)
                show_usage
                exit 0
                ;;
            --global)
                if [ -n "$INSTALL_MODE" ]; then
                    print_error "Cannot specify both --global and --project"
                    echo ""
                    show_usage
                    exit 1
                fi
                INSTALL_MODE="global"
                PROJECT_PATH="$HOME/.claude"
                shift
                ;;
            --project)
                if [ -n "$INSTALL_MODE" ]; then
                    print_error "Cannot specify both --global and --project"
                    echo ""
                    show_usage
                    exit 1
                fi
                if [ -z "$2" ] || [[ "$2" == --* ]]; then
                    print_error "--project requires a path argument"
                    echo ""
                    show_usage
                    exit 1
                fi
                INSTALL_MODE="project"
                PROJECT_PATH="$2"
                shift 2
                ;;
            --bedrock)
                USE_BEDROCK=true
                shift
                ;;
            --enable-opus)
                ENABLE_OPUS=true
                shift
                ;;
            -*)
                print_error "Unknown option: $1"
                echo ""
                show_usage
                exit 1
                ;;
            *)
                print_error "Unexpected argument: $1"
                echo ""
                show_usage
                exit 1
                ;;
        esac
    done

    # Validate installation mode
    if [ -z "$INSTALL_MODE" ]; then
        print_error "Installation mode is required (--global or --project <path>)"
        echo ""
        show_usage
        exit 1
    fi

    # Convert to absolute path and validate
    if [ "$INSTALL_MODE" = "project" ]; then
        PROJECT_PATH=$(cd "$PROJECT_PATH" && pwd)
        if [ ! -d "$PROJECT_PATH" ]; then
            print_error "Project path does not exist: $PROJECT_PATH"
            exit 1
        fi
        TARGET_DIR="$PROJECT_PATH/.claude"
    else
        TARGET_DIR="$PROJECT_PATH"
    fi

    print_header

    print_info "Installation mode: $([ "$INSTALL_MODE" = "global" ] && echo "Global" || echo "Project-specific")"
    print_info "Target directory: $TARGET_DIR"
    print_info "Bedrock mode: $([ "$USE_BEDROCK" = true ] && echo "Enabled" || echo "Disabled")"
    print_info "Opus model: $([ "$ENABLE_OPUS" = true ] && echo "Enabled" || echo "Disabled (using Sonnet 4.5)")"
    echo ""

    # Create target directory
    mkdir -p "$TARGET_DIR"

    # Install components
    install_component "agents" "$TARGET_DIR"
    install_component "commands" "$TARGET_DIR"

    # Verify
    if verify_installation "$TARGET_DIR"; then
        show_summary "$TARGET_DIR"
        echo -e "${GREEN}Installation completed successfully!${NC}"
        echo ""

        if [ "$INSTALL_MODE" = "project" ]; then
            echo "Next steps:"
            echo "  cd $PROJECT_PATH"
            echo "  claude @security-reviewer"
            echo "  claude /docs:docs-create \"your topic\""
        else
            echo "Next steps:"
            echo "  cd your-project"
            echo "  claude @security-reviewer"
            echo "  claude /docs:docs-create \"your topic\""
        fi
        echo ""
    else
        show_summary "$TARGET_DIR"
        print_error "Installation completed with warnings"
        exit 1
    fi
}

# Run main function
main "$@"
