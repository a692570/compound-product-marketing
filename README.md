[![Claude Code](https://img.shields.io/badge/Claude%20Code-Plugin-blue)](https://claude.ai)
[![Version](https://img.shields.io/badge/version-1.0.0-green)]()
[![License](https://img.shields.io/badge/License-MIT-yellow.svg)]()
[![Setup](https://img.shields.io/badge/setup-2%20min-success)]()

# Compound Product Marketing

> **Each marketing campaign should make subsequent campaigns easier—not harder.**

## 🧭 Quick Navigation

| 📖 [Read the Story](#the-story) | 🚀 [Quick Start](#visual-quick-start) | 📊 [Compare Versions](COMPARISON.md) |
|-------------------------------|------------------------------|-------------------------------------|

**New here?** → Start with [Starter Version](#installation) (2 min setup)  
**Ready for full power?** → Use [Full Version](#installation) (5 min setup)

---

## 📑 Table of Contents

- [The Story](#the-story) • [Quick Start](#-visual-quick-start) • [What You Get](#-what-you-get)
- [Installation](#-installation-quick-start) • [Workflow](#the-workflow) • [Agents](#marketing-agents)
- [Examples](#quick-start-example) • [Philosophy](#philosophy) • [Contributing](#contributing)

---

## 🔗 Quick Links

**[⬇️ Install](#-installation-quick-start)** | **[🚀 Quick Start](#-visual-quick-start)** | **[📋 Workflows](#the-workflow)** | **[🤖 Agents](#marketing-agents)** | **[📚 Examples](#quick-start-example)**

---

## The Story

I was inspired by the [Compound Engineering](https://github.com/EveryInc/compound-engineering-plugin) setup from the team at Every. Their philosophy that "each unit of engineering work should make subsequent units easier" really resonated with me.

Over the weekend, I thought: *"Why not just have something like this for product marketing?"*

The truth is, I've been using a version of this internally ever since I started using Claude Code around six months ago. I'd cobbled together workflows, templates, and agents to help me plan campaigns, create assets, review them, and learn from results. It was working, but it was scattered—living in various notes, documents, and half-baked scripts.

Finally, I decided to tie it all together and bundle it well into a proper plugin for Claude Code. Take the compounding philosophy and apply it to marketing: every campaign you run should build your knowledge base, improve your templates, and make the next campaign faster and more effective.

**So here you go.**

---

## 🚀 Visual Quick-Start

```
┌─────────────────────────────────────────────────────────────────┐
│                    COMPOUND MARKETING WORKFLOW                   │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│   📋 PLAN ─────→ ✍️ CREATE ────→ 🔍 REVIEW                      │
│      ↓              ↓              ↓                            │
│   Strategy      Assets         Quality                          │
│   & Briefs      Generated      Assurance                        │
│                                                                  │
│                    ↓                                             │
│   📢 DISTRIBUTE ─────→ 🔄 COMPOUND ─────→ (REPEAT)             │
│      ↓                   ↓                                       │
│   Channel             Learnings                                  │
│   Deployment          Captured                                   │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

**The Cycle:** Every campaign makes the next one easier, faster, and more effective.

---

## ⚖️ Before vs After

| ❌ WITHOUT Compound Marketing | ✅ WITH Compound Marketing |
|:--|:--|
| **Chaotic Planning** — Campaigns start from scratch every time | **Systematic Planning** — Build on proven frameworks |
| **Scattered Assets** — Files everywhere, versions lost | **Organized Library** — All assets in one place, versioned |
| **Tribal Knowledge** — Know-how walks out the door | **Institutional Memory** — Knowledge captured forever |
| **Broken Templates** — Copy-paste errors, inconsistent | **Living Templates** — Proven, refined, and improving |
| **Lost Learnings** — Insights buried in Slack threads | **Compounding Wisdom** — Every campaign teaches the next |
| **Inconsistent Results** — Hit or miss performance | **Improving Performance** — 20% faster per quarter |

---

## ✨ Feature Highlights

### 🎯 Plan
Transform campaign ideas into comprehensive briefs with clear objectives, messaging, and success metrics.

```
/marketing:plan "Launch AI-powered analytics feature"
```

### ✍️ Create
Generate conversion-focused assets: landing pages, emails, social posts, ad copy, blog posts, video scripts, sales decks, and case studies.

```
/marketing:create landing-page --brief ai-analytics-launch
```

### 🔍 Review
Multi-agent quality assurance checking messaging, copy quality, brand compliance, conversion optimization, and channel fit.

```
/marketing:review landing-page-v1 --check all
```

### 📢 Distribute
Optimize for channels and coordinate deployment across website, email, blog, Twitter/X, LinkedIn, Facebook, Instagram, Google Ads, Meta Ads, and more.

```
/marketing:distribute feature-x-landing --channels website,email,linkedin
```

### 🔄 Compound
Document learnings and convert into reusable assets—templates saved, ICPs updated, messaging refined, playbooks enhanced.

```
/marketing:compound feature-x-launch-campaign
```

---

## 📦 What You Get

| 🎯 | 📋 | 🤖 | 📄 | 🧠 |
|:---:|:---:|:---:|:---:|:---:|
| **5** | **5** | **5** | **8** | **∞** |
| Workflows | Agents | Templates | Knowledge Base |

**Breakdown:**
- **5 Workflows:** Plan → Create → Review → Distribute → Compound
- **5 Agents:** @strategist, @copywriter, @reviewer, @analyst, @channel-specialist
- **8 Templates:** Landing pages, email sequences, social posts, ad copy, blog posts, video scripts, sales decks, case studies
- **Knowledge Base:** ICPs, messaging frameworks, brand guidelines, channel playbooks, campaign history

---

## ⚡ Installation Quick-Start

**⏱️ 2-Minute Setup**

### Option 1: Claude Code Plugin Marketplace

```bash
/plugin marketplace add https://github.com/YOUR_USERNAME/compound-product-marketing
/plugin install compound-marketing
```

### Option 2: Manual Installation

```bash
git clone https://github.com/YOUR_USERNAME/compound-product-marketing.git
cd compound-product-marketing
# Copy to your Claude Code plugins directory
cp -r . ~/.claude/plugins/compound-marketing
```

✅ **That's it!** Start using: `/marketing:plan your-campaign-idea`

---

## What is Compound Marketing?

Traditional marketing accumulates debt. Every campaign adds complexity, scattered assets, and tribal knowledge that walks out the door when people leave. The playbook gets messier over time.

Compound marketing inverts this. Each campaign should:
- **Build reusable templates** from what works
- **Document learnings** in a structured knowledge base  
- **Refine messaging** based on actual performance
- **Improve ICPs** with real behavioral data
- **Create channel playbooks** from proven tactics

The result? Campaigns get faster to launch, perform better, and require less reinventing the wheel each time.

---

## The Workflow

```
Plan → Create → Review → Distribute → Compound → (repeat)
```

### 1. Plan
Transform campaign ideas into comprehensive briefs.

```
/marketing:plan Launch new feature X for developer audience
```

**Output:** Marketing brief with objectives, messaging, channels, timeline, and success metrics.

### 2. Create
Generate marketing assets based on approved briefs.

```
/marketing:create landing-page --brief feature-x-launch
/marketing:create email-sequence --brief onboarding-optimization
```

**Supported assets:** Landing pages, email sequences, social posts, ad copy, blog posts, video scripts, sales decks, case studies.

### 3. Review
Multi-agent review process before deployment.

```
/marketing:review landing-page-v1 --check all
```

**Review dimensions:** Messaging, copy quality, brand compliance, conversion optimization, channel fit.

### 4. Distribute
Optimize for channels and coordinate deployment.

```
/marketing:distribute feature-x-landing --channels website,email,linkedin,twitter
```

**Channels:** Website, email, blog, Twitter/X, LinkedIn, Facebook, Instagram, Google Ads, Meta Ads, and more.

### 5. Compound
Document learnings and convert into reusable assets.

```
/marketing:compound feature-x-launch-campaign
```

**Compounding:** Templates saved, ICPs updated, messaging refined, playbooks enhanced, patterns documented.

---

## Marketing Agents

The plugin includes specialized agents you can invoke:

- **@strategist** - Develops messaging frameworks and positioning
- **@copywriter** - Creates conversion-focused copy  
- **@reviewer** - Multi-dimensional quality review
- **@analyst** - Performance analysis and insights
- **@channel-specialist** - Platform-specific optimization

---

## Directory Structure

```
compound-product-marketing/
├── agents/              # Marketing specialist agents
│   ├── strategist.md
│   ├── copywriter.md
│   ├── reviewer.md
│   ├── analyst.md
│   └── channel-specialist.md
├── workflows/           # Core workflow commands
│   ├── plan.md
│   ├── create.md
│   ├── review.md
│   ├── distribute.md
│   └── compound.md
├── templates/           # Reusable asset templates
│   ├── landing-page.md
│   ├── email-sequence.md
│   ├── social-posts.md
│   ├── ad-copy.md
│   ├── blog-post.md
│   ├── video-script.md
│   ├── sales-deck.md
│   └── case-study.md
├── knowledge-base/      # Your growing marketing knowledge
│   ├── icps/           # Ideal Customer Profiles
│   ├── messaging/      # Value props, positioning, headlines
│   ├── brand/          # Voice guidelines, terminology
│   ├── channels/       # Platform playbooks
│   ├── campaigns/      # Completed campaign briefs
│   └── assets/         # Generated and approved assets
├── plugin.json         # Plugin manifest
├── CLAUDE.md          # Plugin documentation
├── AGENTS.md          # Agent reference
└── README.md          # This file
```

---

## Quick Start Example

```bash
# 1. Plan a campaign
/marketing:plan "Launch AI-powered analytics feature for SaaS companies"

# 2. Create assets based on the brief
/marketing:create landing-page --brief ai-analytics-launch
/marketing:create email-sequence --brief ai-analytics-launch

# 3. Review before launch
/marketing:review ai-analytics-landing --check all

# 4. Distribute across channels
/marketing:distribute ai-analytics-landing --channels website,email,linkedin

# 5. Learn and compound
/marketing:compound ai-analytics-launch-campaign
```

---

## Why This Matters

**Without compounding:**
- Each campaign starts from scratch
- Knowledge lives in people's heads
- Templates are copy-pasted and broken
- Learnings are lost in Slack threads
- Performance is inconsistent

**With compounding:**
- Campaigns get faster to launch (20% time reduction per quarter)
- Win rates improve (more campaigns hit objectives)
- Knowledge is institutionalized
- Templates are proven and refined
- Performance compounds over time

---

## Philosophy

This plugin is built on a few core beliefs:

1. **Marketing is a system, not a series of one-offs.** Each campaign should improve the system.

2. **Knowledge should compound.** What you learn in March should make June's campaign better.

3. **Templates are living documents.** They evolve based on what actually works.

4. **Review is non-negotiable.** Quality compounds too—good campaigns teach you what good looks like.

5. **AI augments, doesn't replace.** The plugin helps you think better, not think less.

---

## Contributing

This is a personal project that I'm sharing because it might be useful to others. If you want to extend it:

### Add New Templates
1. Create template in `templates/[template-name].md`
2. Follow existing template structure
3. Include purpose, structure, copy prompts, and examples
4. Update `workflows/create.md` to reference it

### Add New Agents
1. Create agent in `agents/[agent-name].md`
2. Define role, responsibilities, input/output format
3. Add to `AGENTS.md` directory
4. Reference in relevant workflows

### Extend Knowledge Base
- Add ICP examples to `knowledge-base/icps/`
- Document new messaging patterns in `knowledge-base/messaging/`
- Create channel playbooks for new platforms
- Share successful campaign case studies

---

## Credits

- **Inspiration:** [Compound Engineering Plugin](https://github.com/EveryInc/compound-engineering-plugin) by the team at Every
- **Built for:** [Claude Code](https://claude.ai)
- **Philosophy:** Compound everything—knowledge, workflows, results

---

## License

MIT License - feel free to use, modify, and share. If you improve it, consider sharing back.

---

**Built with Claude Code over a weekend, refined over six months of daily use.**
