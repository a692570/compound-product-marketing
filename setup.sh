#!/bin/bash

# Compound Product Marketing Plugin Setup Wizard
# Supports Mac and Linux

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color
BOLD='\033[1m'

# Plugin directory
PLUGIN_DIR="$HOME/.claude/plugins/compound-marketing"
KNOWLEDGE_BASE_DIR="$PLUGIN_DIR/knowledge-base"

# User inputs
COMPANY_NAME=""
TARGET_AUDIENCE=""
BRAND_VOICE=""
VERSION_TYPE=""

# ============================================
# HELPER FUNCTIONS
# ============================================

print_header() {
    echo ""
    echo -e "${BLUE}${BOLD}╔════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${BLUE}${BOLD}║     Compound Product Marketing Plugin Setup Wizard         ║${NC}"
    echo -e "${BLUE}${BOLD}╚════════════════════════════════════════════════════════════╝${NC}"
    echo ""
}

print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

print_info() {
    echo -e "${CYAN}ℹ $1${NC}"
}

print_step() {
    echo -e "${BOLD}→ $1${NC}"
}

# ============================================
# PREREQUISITES CHECK
# ============================================

check_prerequisites() {
    print_step "Checking prerequisites..."
    
    local all_good=true
    
    # Check if git is installed
    if command -v git &> /dev/null; then
        print_success "Git is installed"
    else
        print_error "Git is not installed. Please install git first."
        echo "   Visit: https://git-scm.com/downloads"
        all_good=false
    fi
    
    # Check if Claude Code plugin directory exists
    if [ -d "$HOME/.claude/plugins" ]; then
        print_success "Claude Code plugin directory exists"
    else
        print_warning "Claude Code plugin directory not found at ~/.claude/plugins/"
        echo "   Creating directory..."
        mkdir -p "$HOME/.claude/plugins"
        if [ $? -eq 0 ]; then
            print_success "Created plugin directory"
        else
            print_error "Failed to create plugin directory"
            all_good=false
        fi
    fi
    
    # Check if Claude Code is installed (by checking for common binaries)
    if command -v claude &> /dev/null || command -v claude-code &> /dev/null || [ -f "$HOME/.claude/bin/claude" ]; then
        print_success "Claude Code is installed"
    else
        print_warning "Claude Code binary not found in PATH"
        echo "   This is OK if Claude Code is installed but not in PATH"
        echo "   The plugin will still work if Claude Code is installed"
    fi
    
    if [ "$all_good" = false ]; then
        echo ""
        print_error "Some prerequisites are missing. Please fix them and run again."
        exit 1
    fi
    
    echo ""
    print_success "All prerequisites met!"
    echo ""
}

# ============================================
# INTERACTIVE SETUP
# ============================================

interactive_setup() {
    print_step "Welcome to the Compound Product Marketing Plugin!"
    echo ""
    echo "This wizard will help you set up your marketing automation"
    echo "system within Claude Code. You'll be able to:"
    echo ""
    echo "  • Generate ICPs, campaigns, and content strategies"
    echo "  • Create multi-channel marketing plans"
    echo "  • Manage your marketing knowledge base"
    echo "  • Execute campaigns with AI-powered workflows"
    echo ""
    
    read -p "Press Enter to continue..."
    echo ""
    
    # Ask for version type
    print_step "Select installation version:"
    echo ""
    echo "  [1] Starter - Basic templates and examples"
    echo "  [2] Full    - Complete system with all features"
    echo ""
    
    while true; do
        read -p "Enter your choice (1 or 2): " version_choice
        case $version_choice in
            1)
                VERSION_TYPE="starter"
                print_success "Selected: Starter version"
                break
                ;;
            2)
                VERSION_TYPE="full"
                print_success "Selected: Full version"
                break
                ;;
            *)
                print_error "Invalid choice. Please enter 1 or 2."
                ;;
        esac
    done
    
    echo ""
    
    # Ask for company/product name
    print_step "Company/Product Information"
    echo ""
    read -p "Enter your company or product name: " COMPANY_NAME
    if [ -z "$COMPANY_NAME" ]; then
        COMPANY_NAME="My Product"
        print_warning "No name provided, using default: 'My Product'"
    else
        print_success "Company/Product: $COMPANY_NAME"
    fi
    
    echo ""
    
    # Ask for target audience
    print_step "Target Audience"
    echo ""
    echo "Describe your ideal customer or target audience:"
    echo "(e.g., 'SaaS startups with 10-50 employees', 'Busy marketing managers', etc.)"
    echo ""
    read -p "Target audience: " TARGET_AUDIENCE
    if [ -z "$TARGET_AUDIENCE" ]; then
        TARGET_AUDIENCE="Business professionals"
        print_warning "No audience provided, using default: 'Business professionals'"
    else
        print_success "Target audience: $TARGET_AUDIENCE"
    fi
    
    echo ""
    
    # Ask for brand voice
    print_step "Brand Voice"
    echo ""
    echo "Select your default brand voice:"
    echo ""
    echo "  [1] Professional - Formal, authoritative, business-focused"
    echo "  [2] Casual       - Friendly, conversational, approachable"
    echo "  [3] Technical    - Precise, detailed, expert-level"
    echo "  [4] Playful      - Fun, energetic, creative"
    echo "  [5] Inspirational - Motivational, visionary, aspirational"
    echo ""
    
    while true; do
        read -p "Enter your choice (1-5): " voice_choice
        case $voice_choice in
            1) BRAND_VOICE="professional"; break ;;
            2) BRAND_VOICE="casual"; break ;;
            3) BRAND_VOICE="technical"; break ;;
            4) BRAND_VOICE="playful"; break ;;
            5) BRAND_VOICE="inspirational"; break ;;
            *) print_error "Invalid choice. Please enter 1-5." ;;
        esac
    done
    
    print_success "Brand voice: $BRAND_VOICE"
    echo ""
}

# ============================================
# INSTALLATION
# ============================================

install_plugin() {
    print_step "Installing plugin files..."
    
    # Create plugin directory
    if [ -d "$PLUGIN_DIR" ]; then
        print_warning "Plugin directory already exists. Updating..."
        rm -rf "$PLUGIN_DIR"
    fi
    
    mkdir -p "$PLUGIN_DIR"
    print_success "Created plugin directory: $PLUGIN_DIR"
    
    # Create subdirectories
    mkdir -p "$PLUGIN_DIR/commands"
    mkdir -p "$PLUGIN_DIR/templates"
    mkdir -p "$PLUGIN_DIR/agents"
    mkdir -p "$KNOWLEDGE_BASE_DIR/icp"
    mkdir -p "$KNOWLEDGE_BASE_DIR/campaigns"
    mkdir -p "$KNOWLEDGE_BASE_DIR/content"
    mkdir -p "$KNOWLEDGE_BASE_DIR/brand"
    mkdir -p "$KNOWLEDGE_BASE_DIR/analytics"
    
    print_success "Created directory structure"
    
    # Create main command file
    cat > "$PLUGIN_DIR/commands/marketing.json" << 'EOF'
{
  "name": "marketing",
  "description": "Compound Product Marketing automation system",
  "commands": {
    "plan": {
      "description": "Create a marketing campaign plan",
      "usage": "/marketing:plan [campaign idea]"
    },
    "icp": {
      "description": "Generate or update Ideal Customer Profile",
      "usage": "/marketing:icp [product description]"
    },
    "content": {
      "description": "Create content for a campaign",
      "usage": "/marketing:content [campaign name]"
    },
    "analyze": {
      "description": "Analyze marketing performance",
      "usage": "/marketing:analyze [campaign name]"
    },
    "help": {
      "description": "Show help information",
      "usage": "/marketing:help"
    }
  }
}
EOF
    
    print_success "Created command definitions"
    
    # Create ICP template
    create_icp_template
    
    # Create brand voice template
    create_brand_voice_template
    
    # Create config file
    create_config_file
    
    # Create first campaign folder
    create_first_campaign
    
    echo ""
    print_success "Installation complete!"
    echo ""
}

# ============================================
# TEMPLATE CREATION
# ============================================

create_icp_template() {
    print_step "Creating ICP template..."
    
    cat > "$KNOWLEDGE_BASE_DIR/icp/initial-icp.md" << EOF
# Ideal Customer Profile (ICP)

**Product:** ${COMPANY_NAME}
**Created:** $(date +"%Y-%m-%d")

## Target Audience

${TARGET_AUDIENCE}

## Demographics

- **Industry:** 
- **Company Size:** 
- **Job Titles:** 
- **Location:** 

## Psychographics

- **Pain Points:**
  - 
  - 
  - 
- **Goals:**
  - 
  - 
- **Challenges:**
  - 
  - 

## Behavioral Characteristics

- **Buying Process:** 
- **Decision Makers:** 
- **Budget Range:** 

## Value Proposition

How ${COMPANY_NAME} solves their problems:

1. 
2. 
3. 

## Messaging Guidelines

**Key Messages:**
- 
- 
- 

**Tone:** ${BRAND_VOICE}

---

*Update this profile as you learn more about your customers*
EOF
    
    print_success "Created ICP template"
}

create_brand_voice_template() {
    print_step "Creating brand voice template..."
    
    cat > "$KNOWLEDGE_BASE_DIR/brand/brand-voice.md" << EOF
# Brand Voice Guidelines

**Company:** ${COMPANY_NAME}
**Voice:** ${BRAND_VOICE}

## Voice Characteristics

$(case $BRAND_VOICE in
    professional)
        echo "- Formal and authoritative"
        echo "- Business-focused language"
        echo "- Clear and concise"
        echo "- Professional without being stiff"
        ;;
    casual)
        echo "- Friendly and approachable"
        echo "- Conversational tone"
        echo "- Use contractions and casual phrases"
        echo "- Relatable and warm"
        ;;
    technical)
        echo "- Precise and detailed"
        echo "- Expert-level terminology"
        echo "- Data-driven"
        echo "- Thorough explanations"
        ;;
    playful)
        echo "- Fun and energetic"
        echo "- Creative wordplay"
        echo "- Enthusiastic tone"
        echo "- Memorable and unique"
        ;;
    inspirational)
        echo "- Motivational and uplifting"
        echo "- Visionary language"
        echo "- Aspirational messaging"
        echo "- Empowering tone"
        ;;
esac)

## Writing Guidelines

- Always consider your audience: ${TARGET_AUDIENCE}
- Be consistent across all channels
- Adapt tone slightly for different platforms while maintaining core voice
- Use active voice
- Keep sentences clear and focused

## Words to Use

- 
- 
- 

## Words to Avoid

- 
- 
- 

---

*Reference this guide when creating any marketing content*
EOF
    
    print_success "Created brand voice template"
}

create_config_file() {
    print_step "Creating configuration file..."
    
    cat > "$PLUGIN_DIR/config.json" << EOF
{
  "version": "1.0.0",
  "installation": {
    "date": "$(date -u +"%Y-%m-%dT%H:%M:%SZ")",
    "version_type": "${VERSION_TYPE}",
    "platform": "$(uname -s)"
  },
  "company": {
    "name": "${COMPANY_NAME}",
    "target_audience": "${TARGET_AUDIENCE}"
  },
  "brand": {
    "voice": "${BRAND_VOICE}"
  },
  "features": {
    "campaign_planning": true,
    "icp_generation": true,
    "content_creation": true,
    "analytics": true,
    "multi_channel": true
  },
  "preferences": {
    "default_output_format": "markdown",
    "auto_save_campaigns": true,
    "verbose_mode": false
  }
}
EOF
    
    print_success "Created configuration file"
}

create_first_campaign() {
    print_step "Creating first campaign folder..."
    
    local campaign_dir="$KNOWLEDGE_BASE_DIR/campaigns/first-campaign"
    mkdir -p "$campaign_dir"
    
    cat > "$campaign_dir/README.md" << EOF
# First Campaign: Getting Started

This is your first campaign workspace. Use this folder to organize all materials for your marketing campaigns.

## Campaign Structure

Each campaign should include:

- \`plan.md\` - Campaign strategy and plan
- \`content/\` - All content assets
- \`timeline.md\` - Campaign timeline and milestones
- \`metrics.md\` - KPIs and success metrics
- \`results.md\` - Performance analysis

## Quick Start

To create your first campaign, run:

\`\`\`
/marketing:plan "Your campaign idea here"
\`\`\`

For example:
\`\`\`
/marketing:plan "Launch new feature for ${TARGET_AUDIENCE}"
\`\`\`

## Tips

- Start with your ICP in mind (${TARGET_AUDIENCE})
- Use your brand voice: ${BRAND_VOICE}
- Reference existing content in the knowledge base
- Track everything in this folder

Happy marketing! 🚀
EOF
    
    print_success "Created first campaign folder"
}

# ============================================
# VERIFICATION
# ============================================

verify_installation() {
    print_step "Verifying installation..."
    
    local all_good=true
    
    # Check plugin directory
    if [ -d "$PLUGIN_DIR" ]; then
        print_success "Plugin directory exists"
    else
        print_error "Plugin directory not found"
        all_good=false
    fi
    
    # Check config file
    if [ -f "$PLUGIN_DIR/config.json" ]; then
        print_success "Configuration file exists"
    else
        print_error "Configuration file not found"
        all_good=false
    fi
    
    # Check commands
    if [ -f "$PLUGIN_DIR/commands/marketing.json" ]; then
        print_success "Command definitions exist"
    else
        print_error "Command definitions not found"
        all_good=false
    fi
    
    # Check ICP template
    if [ -f "$KNOWLEDGE_BASE_DIR/icp/initial-icp.md" ]; then
        print_success "ICP template created"
    else
        print_error "ICP template not found"
        all_good=false
    fi
    
    # Check knowledge base structure
    if [ -d "$KNOWLEDGE_BASE_DIR/campaigns" ] && 
       [ -d "$KNOWLEDGE_BASE_DIR/content" ] && 
       [ -d "$KNOWLEDGE_BASE_DIR/brand" ]; then
        print_success "Knowledge base structure complete"
    else
        print_error "Knowledge base structure incomplete"
        all_good=false
    fi
    
    echo ""
    
    if [ "$all_good" = true ]; then
        print_success "All verifications passed!"
    else
        print_error "Some verifications failed. Please check the errors above."
        exit 1
    fi
    
    echo ""
}

# ============================================
# SUCCESS MESSAGE
# ============================================

show_success_message() {
    echo ""
    echo -e "${GREEN}${BOLD}╔════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${GREEN}${BOLD}║                   ✅ SETUP COMPLETE!                       ║${NC}"
    echo -e "${GREEN}${BOLD}╚════════════════════════════════════════════════════════════╝${NC}"
    echo ""
    echo -e "${BOLD}Your Compound Product Marketing plugin is ready!${NC}"
    echo ""
    echo -e "${CYAN}${BOLD}Next Steps:${NC}"
    echo ""
    echo "  1. ${BOLD}Create your first campaign:${NC}"
    echo "     /marketing:plan \"Launch new feature for ${TARGET_AUDIENCE}\""
    echo ""
    echo "  2. ${BOLD}Review your knowledge base:${NC}"
    echo "     $KNOWLEDGE_BASE_DIR/"
    echo ""
    echo "  3. ${BOLD}Update your ICP:${NC}"
    echo "     Edit: $KNOWLEDGE_BASE_DIR/icp/initial-icp.md"
    echo ""
    echo "  4. ${BOLD}Review brand voice:${NC}"
    echo "     Edit: $KNOWLEDGE_BASE_DIR/brand/brand-voice.md"
    echo ""
    echo -e "${CYAN}${BOLD}Available Commands:${NC}"
    echo ""
    echo "  /marketing:plan    - Create a marketing campaign plan"
    echo "  /marketing:icp     - Generate or update Ideal Customer Profile"
    echo "  /marketing:content - Create content for a campaign"
    echo "  /marketing:analyze - Analyze marketing performance"
    echo "  /marketing:help    - Show help information"
    echo ""
    echo -e "${CYAN}${BOLD}Try this:${NC}"
    echo ""
    echo "  /marketing:plan \"Launch new feature for ${TARGET_AUDIENCE}\""
    echo ""
    echo -e "${YELLOW}💡 Pro tip: Check the first-campaign folder for examples and templates${NC}"
    echo ""
    echo -e "${GREEN}${BOLD}Happy marketing! 🚀${NC}"
    echo ""
}

# ============================================
# HELP MESSAGE
# ============================================

show_help() {
    echo ""
    echo -e "${BLUE}${BOLD}Compound Product Marketing Plugin Setup${NC}"
    echo ""
    echo "This script installs the Compound Product Marketing plugin for Claude Code."
    echo ""
    echo -e "${BOLD}Usage:${NC}"
    echo "  ./setup.sh           Run the interactive setup wizard"
    echo "  ./setup.sh --help    Show this help message"
    echo "  ./setup.sh -h        Show this help message"
    echo ""
    echo -e "${BOLD}What it does:${NC}"
    echo "  • Checks prerequisites (git, Claude Code)"
    echo "  • Creates plugin directory structure"
    echo "  • Sets up knowledge base folders"
    echo "  • Creates ICP and brand voice templates"
    echo "  • Configures default settings"
    echo "  • Verifies installation"
    echo ""
    echo -e "${BOLD}Requirements:${NC}"
    echo "  • macOS or Linux"
    echo "  • Git installed"
    echo "  • Claude Code installed"
    echo ""
    echo -e "${BOLD}After installation:${NC}"
    echo "  Use /marketing: commands in Claude Code to access the plugin"
    echo ""
    echo "For more information, visit: https://github.com/your-repo/compound-marketing"
    echo ""
}

# ============================================
# MAIN
# ============================================

main() {
    # Check for help flag
    if [ "$1" = "--help" ] || [ "$1" = "-h" ]; then
        show_help
        exit 0
    fi
    
    # Print header
    print_header
    
    # Check prerequisites
    check_prerequisites
    
    # Interactive setup
    interactive_setup
    
    # Install plugin
    install_plugin
    
    # Verify installation
    verify_installation
    
    # Show success message
    show_success_message
}

# Run main function
main "$@"
