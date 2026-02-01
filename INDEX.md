# Compound Marketing - Master Index

> **Quick Navigation:** 📖 [Story](#start-here) | 🚀 [Quick Start](#quick-start) | 📊 [Compare Versions](COMPARISON.md) | 🎨 [Visual Guide](VISUAL_GUIDE.md)

---

## 📍 Start Here

**New to Compound Marketing?** Start with these files in order:

1. **[README.md](README.md)** - The story and philosophy (5 min read)
2. **[COMPARISON.md](COMPARISON.md)** - Choose Starter vs Full version (2 min read)
3. **[VISUAL_GUIDE.md](VISUAL_GUIDE.md)** - See the workflow in action (5 min read)
4. **Pick your first workflow** below and start creating!

---

## 🗂️ File Directory

### 📚 Core Documentation

| File | Purpose | Read Time |
|------|---------|-----------|
| [README.md](README.md) | Project overview, philosophy, installation | 5 min |
| [COMPARISON.md](COMPARISON.md) | Starter vs Full comparison guide | 2 min |
| [VISUAL_GUIDE.md](VISUAL_GUIDE.md) | Visual workflow guide with examples | 5 min |
| [CLAUDE.md](CLAUDE.md) | Plugin documentation for Claude Code | 10 min |
| [AGENTS.md](AGENTS.md) | Complete agent reference manual | 15 min |
| [LICENSE](LICENSE) | MIT License | 1 min |
| [plugin.json](plugin.json) | Plugin manifest | 1 min |

### 🔄 Workflows (The 5 Steps)

| Workflow | Purpose | File | Starter | Full |
|----------|---------|------|---------|------|
| **Plan** 🎯 | Transform ideas into comprehensive briefs | [plan.md](workflows/plan.md) | ✅ | ✅ |
| **Create** ✍️ | Generate marketing assets | [create.md](workflows/create.md) | ✅ | ✅ |
| **Review** 🔍 | Multi-agent quality review | [review.md](workflows/review.md) | ❌ | ✅ |
| **Distribute** 📢 | Optimize and deploy across channels | [distribute.md](workflows/distribute.md) | ❌ | ✅ |
| **Compound** 🔄 | Document learnings and improve | [compound.md](workflows/compound.md) | ✅ | ✅ |

### 👤 Agents (Your Marketing Team)

| Agent | Role | File | Starter | Full |
|-------|------|------|---------|------|
| **Strategist** 🧠 | Marketing strategy architect | [strategist.md](agents/strategist.md) | ✅ | ✅ |
| **Copywriter** ✍️ | Content creator | [copywriter.md](agents/copywriter.md) | ✅ | ✅ |
| **Reviewer** 🔍 | Quality assurance specialist | [reviewer.md](agents/reviewer.md) | ❌ | ✅ |
| **Channel-Specialist** 📢 | Distribution expert | [channel-specialist.md](agents/channel-specialist.md) | ❌ | ✅ |
| **Analyst** 📊 | Performance analyst | [analyst.md](agents/analyst.md) | ❌ | ✅ |

### 📝 Templates (Reusable Assets)

| Template | Purpose | File | Starter | Full |
|----------|---------|------|---------|------|
| **Landing Page** | High-conversion web pages | [landing-page.md](templates/landing-page.md) | ✅ | ✅ |
| **Email Sequence** | Drip campaigns & newsletters | [email-sequence.md](templates/email-sequence.md) | ✅ | ✅ |
| **Social Posts** | LinkedIn, Twitter, etc. | [social-posts.md](templates/social-posts.md) | ✅ | ✅ |
| **Ad Copy** | Google, Meta, LinkedIn ads | [ad-copy.md](templates/ad-copy.md) | ❌ | ✅ |
| **Blog Post** | SEO-optimized articles | [blog-post.md](templates/blog-post.md) | ❌ | ✅ |
| **Video Script** | YouTube, TikTok, etc. | [video-script.md](templates/video-script.md) | ❌ | ✅ |
| **Sales Deck** | Presentation slides | [sales-deck.md](templates/sales-deck.md) | ❌ | ✅ |
| **Case Study** | Customer success stories | [case-study.md](templates/case-study.md) | ❌ | ✅ |

### 🧠 Knowledge Base (Your Marketing Brain)

| Category | Contents | Directory |
|----------|----------|-----------|
| **ICPs** | Ideal Customer Profiles | [knowledge-base/icps/](knowledge-base/icps/) |
| **Messaging** | Value props, headlines, CTAs | [knowledge-base/messaging/](knowledge-base/messaging/) |
| **Brand** | Voice guidelines, terminology | [knowledge-base/brand/](knowledge-base/brand/) |
| **Channels** | Platform playbooks | [knowledge-base/channels/](knowledge-base/channels/) |
| **Campaigns** | Completed campaign briefs | [knowledge-base/campaigns/](knowledge-base/campaigns/) |
| **Assets** | Generated and approved assets | [knowledge-base/assets/](knowledge-base/assets/) |

---

## 🚀 Quick Start

### Option 1: Starter Version (2 min setup)
Perfect for getting started quickly:

```bash
# 1. Plan your first campaign
/marketing:plan "Launch our new feature for small businesses"

# 2. Create your first asset
/marketing:create landing-page --brief my-first-campaign

# 3. Learn and improve
/marketing:compound my-first-campaign
```

### Option 2: Full Version (5 min setup)
For power users who want the complete system:

```bash
# 1. Plan
/marketing:plan "Q1 product launch campaign"

# 2. Create multiple assets
/marketing:create landing-page --brief q1-launch
/marketing:create email-sequence --brief q1-launch
/marketing:create social-posts --brief q1-launch

# 3. Review everything
/marketing:review q1-launch-landing --check all
/marketing:review q1-launch-emails --check all

# 4. Distribute across channels
/marketing:distribute q1-launch --channels website,email,linkedin,twitter

# 5. Learn and compound
/marketing:compound q1-launch-campaign
```

---

## 🎯 Common Tasks

### I want to...

**...plan a new campaign**
→ Read [workflows/plan.md](workflows/plan.md) or use `/marketing:plan`

**...create a landing page**
→ Read [templates/landing-page.md](templates/landing-page.md) or use `/marketing:create landing-page`

**...write an email sequence**
→ Read [templates/email-sequence.md](templates/email-sequence.md) or use `/marketing:create email-sequence`

**...review my content before launch**
→ Read [workflows/review.md](workflows/review.md) or use `/marketing:review`

**...publish to multiple channels**
→ Read [workflows/distribute.md](workflows/distribute.md) or use `/marketing:distribute`

**...document what I learned**
→ Read [workflows/compound.md](workflows/compound.md) or use `/marketing:compound`

**...understand an agent's capabilities**
→ Read [AGENTS.md](AGENTS.md) or check specific agent file in [agents/](agents/)

**...see examples of good marketing**
→ Check [knowledge-base/](knowledge-base/) for templates and examples

---

## 📊 Version Comparison

| | Starter 🚀 | Full ⭐ |
|---|-----------|---------|
| **Setup Time** | 2 minutes | 5 minutes |
| **Workflows** | Plan, Create, Compound | All 5 workflows |
| **Agents** | 2 agents | 5 agents |
| **Templates** | 3 templates | 8 templates |
| **Best For** | Getting started | Power users |
| **Upgrade Path** | Seamless to Full | - |

**[See full comparison →](COMPARISON.md)**

---

## 🔗 External Links

- **Claude Code:** https://claude.ai
- **Inspiration:** [Compound Engineering](https://github.com/EveryInc/compound-engineering-plugin)
- **License:** [MIT](LICENSE)

---

## 💡 Pro Tips

1. **Start small** - Begin with Starter version, upgrade when ready
2. **Read VISUAL_GUIDE.md** - See real examples of campaigns in action
3. **Use agents** - Invoke @strategist, @copywriter, etc. for specific tasks
4. **Compound everything** - Always run `/marketing:compound` after campaigns
5. **Build your knowledge base** - The more you use it, the smarter it gets

---

**Lost?** Start with [README.md](README.md) → [VISUAL_GUIDE.md](VISUAL_GUIDE.md) → Pick a workflow above

**Questions?** Check [AGENTS.md](AGENTS.md) for detailed agent documentation

**Ready to upgrade?** See [COMPARISON.md](COMPARISON.md) for migration path
