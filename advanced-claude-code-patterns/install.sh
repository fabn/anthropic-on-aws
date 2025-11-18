#!/usr/bin/env bash

# Claude Code Advanced Patterns - Project-Based Installer
# Installs agents and commands to a specific project with Bedrock support

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_PATH=""
USE_BEDROCK=false
ENABLE_OPUS=false

# Counters
INSTALLED_COUNT=0
UPDATED_COUNT=0

# Model mappings
declare -A BEDROCK_MODEL_MAP=(
    ["sonnet"]="anthropic.claude-sonnet-4-5-20250929-v1:0"
    ["opus"]="anthropic.claude-opus-4-1-20250805-v1:0"
    ["haiku"]="anthropic.claude-haiku-4-5-20251001-v1:0"
)

# Functions
print_header() {
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${BLUE}  Claude Code Advanced Patterns - Project Installer${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
}

print_success() { echo -e "${GREEN}✓${NC} $1"; }
print_error() { echo -e "${RED}✗${NC} $1"; }
print_warning() { echo -e "${YELLOW}⚠${NC} $1"; }
print_info() { echo -e "${BLUE}ℹ${NC} $1"; }

show_usage() {
    echo "Usage: $0 <project-path> [OPTIONS]"
    echo ""
    echo "Arguments:"
    echo "  <project-path>     Path to project (will install to <path>/.claude/)"
    echo ""
    echo "Options:"
    echo "  --bedrock          Use AWS Bedrock model IDs (EU regions)"
    echo "  --enable-opus      Enable Opus model (default: false, uses Sonnet 4.5 instead)"
    echo "  --help, -h         Show this help message"
    echo ""
    echo "Examples:"
    echo "  # Install to current project (Anthropic API)"
    echo "  $0 ."
    echo ""
    echo "  # Install with Bedrock support (EU regions)"
    echo "  $0 /path/to/project --bedrock"
    echo ""
    echo "  # Install with Bedrock + enable Opus (higher cost)"
    echo "  $0 . --bedrock --enable-opus"
    echo ""
    echo "Model Mappings:"
    echo "  Anthropic API:"
    echo "    sonnet → sonnet"
    echo "    opus   → opus (or sonnet if --enable-opus=false)"
    echo "    haiku  → haiku"
    echo ""
    echo "  AWS Bedrock (--bedrock):"
    echo "    sonnet → anthropic.claude-sonnet-4-5-20250929-v1:0"
    echo "    opus   → anthropic.claude-opus-4-1-20250805-v1:0"
    echo "             (or sonnet-4-5 if --enable-opus=false)"
    echo "    haiku  → anthropic.claude-haiku-4-5-20251001-v1:0"
    echo ""
}

# Transform model ID in file content
transform_model_id() {
    local content="$1"
    local model_line=""

    # Extract model line if exists
    if echo "$content" | grep -q "^model:"; then
        model_line=$(echo "$content" | grep "^model:" | head -1)
        local current_model=$(echo "$model_line" | sed 's/model: *//' | tr -d ' ')
        local new_model="$current_model"

        if [ "$USE_BEDROCK" = true ]; then
            # Map to Bedrock IDs
            case "$current_model" in
                sonnet)
                    new_model="${BEDROCK_MODEL_MAP[sonnet]}"
                    ;;
                opus)
                    if [ "$ENABLE_OPUS" = true ]; then
                        new_model="${BEDROCK_MODEL_MAP[opus]}"
                    else
                        new_model="${BEDROCK_MODEL_MAP[sonnet]}"
                    fi
                    ;;
                haiku)
                    new_model="${BEDROCK_MODEL_MAP[haiku]}"
                    ;;
            esac
        else
            # Anthropic API - only handle opus substitution
            if [ "$current_model" = "opus" ] && [ "$ENABLE_OPUS" = false ]; then
                new_model="sonnet"
            fi
        fi

        # Replace model line in content
        content=$(echo "$content" | sed "s|^model:.*|model: $new_model|")
    fi

    echo "$content"
}

# Install single file with model transformation
install_file() {
    local source="$1"
    local target="$2"
    local relative_path="$3"

    mkdir -p "$(dirname "$target")"

    # Read file content
    local content=$(cat "$source")

    # Transform model IDs if it's an agent file
    if [[ "$source" == */agents/*.md ]]; then
        content=$(transform_model_id "$content")
    fi

    # Write to target
    echo "$content" > "$target"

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
    local source_dir="$SCRIPT_DIR/$component"
    local target_dir="$PROJECT_PATH/.claude/$component"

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
    local target_dir="$PROJECT_PATH/.claude"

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
    echo ""
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${BLUE}  Installation Summary${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
    echo -e "  ${GREEN}Project:${NC}    $PROJECT_PATH/.claude/"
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
                if [ -z "$PROJECT_PATH" ]; then
                    PROJECT_PATH="$1"
                else
                    print_error "Multiple project paths specified"
                    echo ""
                    show_usage
                    exit 1
                fi
                shift
                ;;
        esac
    done

    # Validate project path
    if [ -z "$PROJECT_PATH" ]; then
        print_error "Project path is required"
        echo ""
        show_usage
        exit 1
    fi

    # Convert to absolute path
    PROJECT_PATH=$(cd "$PROJECT_PATH" && pwd)

    if [ ! -d "$PROJECT_PATH" ]; then
        print_error "Project path does not exist: $PROJECT_PATH"
        exit 1
    fi

    print_header

    print_info "Project path: $PROJECT_PATH"
    print_info "Bedrock mode: $([ "$USE_BEDROCK" = true ] && echo "Enabled" || echo "Disabled")"
    print_info "Opus model: $([ "$ENABLE_OPUS" = true ] && echo "Enabled" || echo "Disabled (using Sonnet 4.5)")"
    echo ""

    # Create .claude directory
    mkdir -p "$PROJECT_PATH/.claude"

    # Install components
    install_component "agents"
    install_component "commands"

    # Verify
    if verify_installation; then
        show_summary
        echo -e "${GREEN}Installation completed successfully!${NC}"
        echo ""
        echo "Next steps:"
        echo "  cd $PROJECT_PATH"
        echo "  claude @security-reviewer"
        echo "  claude /docs:docs-create \"your topic\""
        echo ""
    else
        show_summary
        print_error "Installation completed with warnings"
        exit 1
    fi
}

# Run main function
main "$@"
