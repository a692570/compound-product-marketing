#!/usr/bin/env pwsh

# Compound Product Marketing Plugin Setup Wizard
# Supports Windows (PowerShell)

#Requires -Version 5.1

# Error handling
$ErrorActionPreference = "Stop"

# Plugin directory
$PLUGIN_DIR = "$env:USERPROFILE\.claude\plugins\compound-marketing"
$KNOWLEDGE_BASE_DIR = "$PLUGIN_DIR\knowledge-base"

# User inputs
$script:COMPANY_NAME = ""
$script:TARGET_AUDIENCE = ""
$script:BRAND_VOICE = ""
$script:VERSION_TYPE = ""

# ============================================
# HELPER FUNCTIONS
# ============================================

function Write-Header {
    Write-Host ""
    Write-Host "╔════════════════════════════════════════════════════════════╗" -ForegroundColor Blue
    Write-Host "║     Compound Product Marketing Plugin Setup Wizard         ║" -ForegroundColor Blue
    Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor Blue
    Write-Host ""
}

function Write-Success {
    param([string]$Message)
    Write-Host "✓ $Message" -ForegroundColor Green
}

function Write-Error {
    param([string]$Message)
    Write-Host "✗ $Message" -ForegroundColor Red
}

function Write-Warning {
    param([string]$Message)
    Write-Host "⚠ $Message" -ForegroundColor Yellow
}

function Write-Info {
    param([string]$Message)
    Write-Host "ℹ $Message" -ForegroundColor Cyan
}

function Write-Step {
    param([string]$Message)
    Write-Host "→ $Message" -ForegroundColor White -BackgroundColor Black
}

# ============================================
# PREREQUISITES CHECK
# ============================================

function Test-Prerequisites {
    Write-Step "Checking prerequisites..."
    
    $allGood = $true
    
    # Check if git is installed
    try {
        $null = Get-Command git -ErrorAction Stop
        Write-Success "Git is installed"
    } catch {
        Write-Error "Git is not installed. Please install git first."
        Write-Host "   Visit: https://git-scm.com/downloads" -ForegroundColor Gray
        $allGood = $false
    }
    
    # Check if Claude Code plugin directory exists
    $claudePluginsDir = "$env:USERPROFILE\.claude\plugins"
    if (Test-Path $claudePluginsDir) {
        Write-Success "Claude Code plugin directory exists"
    } else {
        Write-Warning "Claude Code plugin directory not found at $claudePluginsDir"
        Write-Host "   Creating directory..." -ForegroundColor Gray
        try {
            New-Item -ItemType Directory -Path $claudePluginsDir -Force | Out-Null
            Write-Success "Created plugin directory"
        } catch {
            Write-Error "Failed to create plugin directory: $_"
            $allGood = $false
        }
    }
    
    # Check if Claude Code is installed
    $claudeInstalled = $false
    try {
        $null = Get-Command claude -ErrorAction Stop
        $claudeInstalled = $true
    } catch {}
    
    try {
        $null = Get-Command claude-code -ErrorAction Stop
        $claudeInstalled = $true
    } catch {}
    
    if (Test-Path "$env:USERPROFILE\.claude\bin\claude.exe") {
        $claudeInstalled = $true
    }
    
    if ($claudeInstalled) {
        Write-Success "Claude Code is installed"
    } else {
        Write-Warning "Claude Code binary not found in PATH"
        Write-Host "   This is OK if Claude Code is installed but not in PATH" -ForegroundColor Gray
        Write-Host "   The plugin will still work if Claude Code is installed" -ForegroundColor Gray
    }
    
    if (-not $allGood) {
        Write-Host ""
        Write-Error "Some prerequisites are missing. Please fix them and run again."
        exit 1
    }
    
    Write-Host ""
    Write-Success "All prerequisites met!"
    Write-Host ""
}

# ============================================
# INTERACTIVE SETUP
# ============================================

function Start-InteractiveSetup {
    Write-Step "Welcome to the Compound Product Marketing Plugin!"
    Write-Host ""
    Write-Host "This wizard will help you set up your marketing automation"
    Write-Host "system within Claude Code. You'll be able to:"
    Write-Host ""
    Write-Host "  • Generate ICPs, campaigns, and content strategies"
    Write-Host "  • Create multi-channel marketing plans"
    Write-Host "  • Manage your marketing knowledge base"
    Write-Host "  • Execute campaigns with AI-powered workflows"
    Write-Host ""
    
    Read-Host "Press Enter to continue..."
    Write-Host ""
    
    # Ask for version type
    Write-Step "Select installation version:"
    Write-Host ""
    Write-Host "  [1] Starter - Basic templates and examples"
    Write-Host "  [2] Full    - Complete system with all features"
    Write-Host ""
    
    $validChoice = $false
    while (-not $validChoice) {
        $versionChoice = Read-Host "Enter your choice (1 or 2)"
        switch ($versionChoice) {
            "1" { 
                $script:VERSION_TYPE = "starter"
                Write-Success "Selected: Starter version"
                $validChoice = $true
            }
            "2" { 
                $script:VERSION_TYPE = "full"
                Write-Success "Selected: Full version"
                $validChoice = $true
            }
            default { 
                Write-Error "Invalid choice. Please enter 1 or 2."
            }
        }
    }
    
    Write-Host ""
    
    # Ask for company/product name
    Write-Step "Company/Product Information"
    Write-Host ""
    $script:COMPANY_NAME = Read-Host "Enter your company or product name"
    if ([string]::IsNullOrWhiteSpace($script:COMPANY_NAME)) {
        $script:COMPANY_NAME = "My Product"
        Write-Warning "No name provided, using default: 'My Product'"
    } else {
        Write-Success "Company/Product: $script:COMPANY_NAME"
    }
    
    Write-Host ""
    
    # Ask for target audience
    Write-Step "Target Audience"
    Write-Host ""
    Write-Host "Describe your ideal customer or target audience:"
    Write-Host "(e.g., 'SaaS startups with 10-50 employees', 'Busy marketing managers', etc.)"
    Write-Host ""
    $script:TARGET_AUDIENCE = Read-Host "Target audience"
    if ([string]::IsNullOrWhiteSpace($script:TARGET_AUDIENCE)) {
        $script:TARGET_AUDIENCE = "Business professionals"
        Write-Warning "No audience provided, using default: 'Business professionals'"
    } else {
        Write-Success "Target audience: $script:TARGET_AUDIENCE"
    }
    
    Write-Host ""
    
    # Ask for brand voice
    Write-Step "Brand Voice"
    Write-Host ""
    Write-Host "Select your default brand voice:"
    Write-Host ""
    Write-Host "  [1] Professional - Formal, authoritative, business-focused"
    Write-Host "  [2] Casual       - Friendly, conversational, approachable"
    Write-Host "  [3] Technical    - Precise, detailed, expert-level"
    Write-Host "  [4] Playful      - Fun, energetic, creative"
    Write-Host "  [5] Inspirational - Motivational, visionary, aspirational"
    Write-Host ""
    
    $validVoice = $false
    while (-not $validVoice) {
        $voiceChoice = Read-Host "Enter your choice (1-5)"
        switch ($voiceChoice) {
            "1" { $script:BRAND_VOICE = "professional"; $validVoice = $true }
            "2" { $script:BRAND_VOICE = "casual"; $validVoice = $true }
            "3" { $script:BRAND_VOICE = "technical"; $validVoice = $true }
            "4" { $script:BRAND_VOICE = "playful"; $validVoice = $true }
            "5" { $script:BRAND_VOICE = "inspirational"; $validVoice = $true }
            default { Write-Error "Invalid choice. Please enter 1-5." }
        }
    }
    
    Write-Success "Brand voice: $script:BRAND_VOICE"
    Write-Host ""
}

# ============================================
# INSTALLATION
# ============================================

function Install-Plugin {
    Write-Step "Installing plugin files..."
    
    # Create plugin directory
    if (Test-Path $PLUGIN_DIR) {
        Write-Warning "Plugin directory already exists. Updating..."
        Remove-Item -Path $PLUGIN_DIR -Recurse -Force
    }
    
    New-Item -ItemType Directory -Path $PLUGIN_DIR -Force | Out-Null
    Write-Success "Created plugin directory: $PLUGIN_DIR"
    
    # Create subdirectories
    New-Item -ItemType Directory -Path "$PLUGIN_DIR\commands" -Force | Out-Null
    New-Item -ItemType Directory -Path "$PLUGIN_DIR\templates" -Force | Out-Null
    New-Item -ItemType Directory -Path "$PLUGIN_DIR\agents" -Force | Out-Null
    New-Item -ItemType Directory -Path "$KNOWLEDGE_BASE_DIR\icp" -Force | Out-Null
    New-Item -ItemType Directory -Path "$KNOWLEDGE_BASE_DIR\campaigns" -Force | Out-Null
    New-Item -ItemType Directory -Path "$KNOWLEDGE_BASE_DIR\content" -Force | Out-Null
    New-Item -ItemType Directory -Path "$KNOWLEDGE_BASE_DIR\brand" -Force | Out-Null
    New-Item -ItemType Directory -Path "$KNOWLEDGE_BASE_DIR\analytics" -Force | Out-Null
    
    Write-Success "Created directory structure"
    
    # Create main command file
    $commandsJson = @'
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
'@
    
    $commandsJson | Out-File -FilePath "$PLUGIN_DIR\commands\marketing.json" -Encoding UTF8
    Write-Success "Created command definitions"
    
    # Create ICP template
    New-ICPTemplate
    
    # Create brand voice template
    New-BrandVoiceTemplate
    
    # Create config file
    New-ConfigFile
    
    # Create first campaign folder
    New-FirstCampaign
    
    Write-Host ""
    Write-Success "Installation complete!"
    Write-Host ""
}

# ============================================
# TEMPLATE CREATION
# ============================================

function New-ICPTemplate {
    Write-Step "Creating ICP template..."
    
    $currentDate = Get-Date -Format "yyyy-MM-dd"
    
    $icpContent = @"
# Ideal Customer Profile (ICP)

**Product:** $($script:COMPANY_NAME)
**Created:** $currentDate

## Target Audience

$($script:TARGET_AUDIENCE)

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

How $($script:COMPANY_NAME) solves their problems:

1. 
2. 
3. 

## Messaging Guidelines

**Key Messages:**
- 
- 
- 

**Tone:** $($script:BRAND_VOICE)

---

*Update this profile as you learn more about your customers*
"@
    
    $icpContent | Out-File -FilePath "$KNOWLEDGE_BASE_DIR\icp\initial-icp.md" -Encoding UTF8
    Write-Success "Created ICP template"
}

function New-BrandVoiceTemplate {
    Write-Step "Creating brand voice template..."
    
    $voiceCharacteristics = switch ($script:BRAND_VOICE) {
        "professional" { @"
- Formal and authoritative
- Business-focused language
- Clear and concise
- Professional without being stiff
"@ }
        "casual" { @"
- Friendly and approachable
- Conversational tone
- Use contractions and casual phrases
- Relatable and warm
"@ }
        "technical" { @"
- Precise and detailed
- Expert-level terminology
- Data-driven
- Thorough explanations
"@ }
        "playful" { @"
- Fun and energetic
- Creative wordplay
- Enthusiastic tone
- Memorable and unique
"@ }
        "inspirational" { @"
- Motivational and uplifting
- Visionary language
- Aspirational messaging
- Empowering tone
"@ }
    }
    
    $brandVoiceContent = @"
# Brand Voice Guidelines

**Company:** $($script:COMPANY_NAME)
**Voice:** $($script:BRAND_VOICE)

## Voice Characteristics

$voiceCharacteristics

## Writing Guidelines

- Always consider your audience: $($script:TARGET_AUDIENCE)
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
"@
    
    $brandVoiceContent | Out-File -FilePath "$KNOWLEDGE_BASE_DIR\brand\brand-voice.md" -Encoding UTF8
    Write-Success "Created brand voice template"
}

function New-ConfigFile {
    Write-Step "Creating configuration file..."
    
    $currentDate = (Get-Date).ToUniversalTime().ToString("yyyy-MM-ddTHH:mm:ssZ")
    $platform = "Windows"
    
    $config = @{
        version = "1.0.0"
        installation = @{
            date = $currentDate
            version_type = $script:VERSION_TYPE
            platform = $platform
        }
        company = @{
            name = $script:COMPANY_NAME
            target_audience = $script:TARGET_AUDIENCE
        }
        brand = @{
            voice = $script:BRAND_VOICE
        }
        features = @{
            campaign_planning = $true
            icp_generation = $true
            content_creation = $true
            analytics = $true
            multi_channel = $true
        }
        preferences = @{
            default_output_format = "markdown"
            auto_save_campaigns = $true
            verbose_mode = $false
        }
    }
    
    $config | ConvertTo-Json -Depth 10 | Out-File -FilePath "$PLUGIN_DIR\config.json" -Encoding UTF8
    Write-Success "Created configuration file"
}

function New-FirstCampaign {
    Write-Step "Creating first campaign folder..."
    
    $campaignDir = "$KNOWLEDGE_BASE_DIR\campaigns\first-campaign"
    New-Item -ItemType Directory -Path $campaignDir -Force | Out-Null
    
    $readmeContent = @"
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
/marketing:plan "Launch new feature for $($script:TARGET_AUDIENCE)"
\`\`\`

## Tips

- Start with your ICP in mind ($($script:TARGET_AUDIENCE))
- Use your brand voice: $($script:BRAND_VOICE)
- Reference existing content in the knowledge base
- Track everything in this folder

Happy marketing! 🚀
"@
    
    $readmeContent | Out-File -FilePath "$campaignDir\README.md" -Encoding UTF8
    Write-Success "Created first campaign folder"
}

# ============================================
# VERIFICATION
# ============================================

function Test-Installation {
    Write-Step "Verifying installation..."
    
    $allGood = $true
    
    # Check plugin directory
    if (Test-Path $PLUGIN_DIR) {
        Write-Success "Plugin directory exists"
    } else {
        Write-Error "Plugin directory not found"
        $allGood = $false
    }
    
    # Check config file
    if (Test-Path "$PLUGIN_DIR\config.json") {
        Write-Success "Configuration file exists"
    } else {
        Write-Error "Configuration file not found"
        $allGood = $false
    }
    
    # Check commands
    if (Test-Path "$PLUGIN_DIR\commands\marketing.json") {
        Write-Success "Command definitions exist"
    } else {
        Write-Error "Command definitions not found"
        $allGood = $false
    }
    
    # Check ICP template
    if (Test-Path "$KNOWLEDGE_BASE_DIR\icp\initial-icp.md") {
        Write-Success "ICP template created"
    } else {
        Write-Error "ICP template not found"
        $allGood = $false
    }
    
    # Check knowledge base structure
    if ((Test-Path "$KNOWLEDGE_BASE_DIR\campaigns") -and 
        (Test-Path "$KNOWLEDGE_BASE_DIR\content") -and 
        (Test-Path "$KNOWLEDGE_BASE_DIR\brand")) {
        Write-Success "Knowledge base structure complete"
    } else {
        Write-Error "Knowledge base structure incomplete"
        $allGood = $false
    }
    
    Write-Host ""
    
    if ($allGood) {
        Write-Success "All verifications passed!"
    } else {
        Write-Error "Some verifications failed. Please check the errors above."
        exit 1
    }
    
    Write-Host ""
}

# ============================================
# SUCCESS MESSAGE
# ============================================

function Show-SuccessMessage {
    Write-Host ""
    Write-Host "╔════════════════════════════════════════════════════════════╗" -ForegroundColor Green
    Write-Host "║                   ✅ SETUP COMPLETE!                       ║" -ForegroundColor Green
    Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor Green
    Write-Host ""
    Write-Host "Your Compound Product Marketing plugin is ready!" -ForegroundColor White -BackgroundColor Black
    Write-Host ""
    Write-Host "Next Steps:" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  1. " -NoNewline
    Write-Host "Create your first campaign:" -ForegroundColor White -BackgroundColor Black
    Write-Host "     /marketing:plan `"Launch new feature for $($script:TARGET_AUDIENCE)`""
    Write-Host ""
    Write-Host "  2. " -NoNewline
    Write-Host "Review your knowledge base:" -ForegroundColor White -BackgroundColor Black
    Write-Host "     $KNOWLEDGE_BASE_DIR\"
    Write-Host ""
    Write-Host "  3. " -NoNewline
    Write-Host "Update your ICP:" -ForegroundColor White -BackgroundColor Black
    Write-Host "     Edit: $KNOWLEDGE_BASE_DIR\icp\initial-icp.md"
    Write-Host ""
    Write-Host "  4. " -NoNewline
    Write-Host "Review brand voice:" -ForegroundColor White -BackgroundColor Black
    Write-Host "     Edit: $KNOWLEDGE_BASE_DIR\brand\brand-voice.md"
    Write-Host ""
    Write-Host "Available Commands:" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  /marketing:plan    - Create a marketing campaign plan"
    Write-Host "  /marketing:icp     - Generate or update Ideal Customer Profile"
    Write-Host "  /marketing:content - Create content for a campaign"
    Write-Host "  /marketing:analyze - Analyze marketing performance"
    Write-Host "  /marketing:help    - Show help information"
    Write-Host ""
    Write-Host "Try this:" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  /marketing:plan `"Launch new feature for $($script:TARGET_AUDIENCE)`""
    Write-Host ""
    Write-Host "💡 Pro tip: Check the first-campaign folder for examples and templates" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Happy marketing! 🚀" -ForegroundColor Green
    Write-Host ""
}

# ============================================
# HELP MESSAGE
# ============================================

function Show-Help {
    Write-Host ""
    Write-Host "Compound Product Marketing Plugin Setup" -ForegroundColor Blue
    Write-Host ""
    Write-Host "This script installs the Compound Product Marketing plugin for Claude Code."
    Write-Host ""
    Write-Host "Usage:" -ForegroundColor White -BackgroundColor Black
    Write-Host "  .\setup.ps1           Run the interactive setup wizard"
    Write-Host "  .\setup.ps1 --help    Show this help message"
    Write-Host "  .\setup.ps1 -h        Show this help message"
    Write-Host ""
    Write-Host "What it does:" -ForegroundColor White -BackgroundColor Black
    Write-Host "  • Checks prerequisites (git, Claude Code)"
    Write-Host "  • Creates plugin directory structure"
    Write-Host "  • Sets up knowledge base folders"
    Write-Host "  • Creates ICP and brand voice templates"
    Write-Host "  • Configures default settings"
    Write-Host "  • Verifies installation"
    Write-Host ""
    Write-Host "Requirements:" -ForegroundColor White -BackgroundColor Black
    Write-Host "  • Windows PowerShell 5.1 or later"
    Write-Host "  • Git installed"
    Write-Host "  • Claude Code installed"
    Write-Host ""
    Write-Host "After installation:" -ForegroundColor White -BackgroundColor Black
    Write-Host "  Use /marketing: commands in Claude Code to access the plugin"
    Write-Host ""
    Write-Host "For more information, visit: https://github.com/your-repo/compound-marketing"
    Write-Host ""
}

# ============================================
# MAIN
# ============================================

function Main {
    param([string[]]$Arguments)
    
    # Check for help flag
    if ($Arguments -contains "--help" -or $Arguments -contains "-h") {
        Show-Help
        exit 0
    }
    
    # Print header
    Write-Header
    
    # Check prerequisites
    Test-Prerequisites
    
    # Interactive setup
    Start-InteractiveSetup
    
    # Install plugin
    Install-Plugin
    
    # Verify installation
    Test-Installation
    
    # Show success message
    Show-SuccessMessage
}

# Run main function
Main -Arguments $args
