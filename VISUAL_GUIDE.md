# Visual Guide to Compound Marketing

## 🔄 The 5-Step Workflow

```
┌─────────┐    ┌─────────┐    ┌─────────┐    ┌─────────┐    ┌─────────┐
│  🎯     │ →  │  ✍️     │ →  │  🔍     │ →  │  📢     │ →  │  🔄     │
│  PLAN   │    │  CREATE │    │  REVIEW │    │DISTRIBUTE│   │ COMPOUND│
│         │    │         │    │         │    │         │    │         │
│ Define  │    │ Generate│    │ Quality │    │ Deploy  │    │ Learn & │
│ strategy│    │ assets  │    │  gates  │    │ channels│    │ improve │
└─────────┘    └─────────┘    └─────────┘    └─────────┘    └─────────┘
     ↑                                                            │
     └────────────────────── Next Campaign ────────────────────────┘
```

## 👤 Meet Your Marketing Team

### 🧠 @strategist - The Marketing Strategy Architect
**Role:** Foundation layer of every campaign
- Develops comprehensive marketing strategies
- Defines measurable goals and KPIs
- Architects campaign frameworks designed for compounding
- Research and understand target audiences

**When to use:** Starting any new marketing initiative, planning quarterly calendars, entering new markets

---

### ✍️ @copywriter - The Content Creator
**Role:** The creative engine that brings strategy to life
- Creates compelling, conversion-focused content
- Generates pillar content and derivative assets
- Adapts content for multiple channels and formats
- Maintains brand voice and messaging consistency

**When to use:** Writing blog posts, creating social content, developing email sequences, crafting ad copy

---

### 🔍 @reviewer - The Quality Assurance Specialist
**Role:** The quality gatekeeper ensuring excellence
- Audits all assets for quality and brand consistency
- Identifies optimization opportunities
- Recommends A/B test variations
- Ensures technical and SEO compliance

**When to use:** Pre-launch quality checks, brand consistency audits, content optimization reviews

---

### 📢 @channel-specialist - The Distribution Expert
**Role:** The distribution engineer maximizing reach and impact
- Optimizes content for specific channels
- Manages multi-platform distribution
- Coordinates cross-channel timing
- Sets up tracking and attribution

**When to use:** Multi-channel content deployment, platform-specific optimization, distribution scheduling

---

### 📊 @analyst - The Performance Analyst
**Role:** The data scientist measuring and optimizing performance
- Tracks and analyzes campaign performance
- Identifies trends and patterns
- Provides data-driven recommendations
- Calculates ROI and attribution
- Documents insights for compounding

**When to use:** Campaign performance analysis, KPI tracking, trend identification, ROI analysis

## 📋 Example Campaign Flow

### Campaign: "AI-Powered Analytics Feature Launch"

**Day 1: Planning** 🎯
```
User: /marketing:plan "Launch AI-powered analytics feature for SaaS companies"

Strategist Output:
├── Campaign Brief
│   ├── Target Audience: SaaS companies (50-200 employees)
│   ├── Key Message: "Turn data into decisions in seconds"
│   ├── Channels: Website, Email, LinkedIn, Twitter
│   ├── Timeline: 4 weeks
│   └── Success Metrics: 500 signups, 20% conversion rate
```

**Day 2-3: Creation** ✍️
```
User: /marketing:create landing-page --brief ai-analytics-launch
User: /marketing:create email-sequence --brief ai-analytics-launch
User: /marketing:create social-posts --brief ai-analytics-launch

Copywriter Output:
├── Landing Page
│   ├── Hero: "Turn Data Into Decisions in Seconds"
│   ├── Body: Feature benefits + social proof
│   └── CTA: "Start Free Trial"
├── Email Sequence (5 emails)
│   ├── Email 1: Announcement
│   ├── Email 2: Feature deep-dive
│   ├── Email 3: Use case story
│   ├── Email 4: Comparison
│   └── Email 5: Final reminder
└── Social Posts (12 posts)
    ├── LinkedIn: Professional angle
    └── Twitter: Quick tips + threads
```

**Day 4: Review** 🔍
```
User: /marketing:review ai-analytics-landing --check all

Reviewer Output:
├── Landing Page Review
│   ├── ✅ Messaging aligns with strategy
│   ├── ✅ Strong value proposition
│   ├── ⚠️ CTA could be more specific
│   └── ✅ SEO optimized
├── Email Sequence Review
│   ├── ✅ Good subject lines
│   ├── ✅ Clear CTAs
│   └── ✅ Mobile-friendly formatting
└── Social Posts Review
    ├── ✅ Platform-appropriate tone
    └── ✅ Hashtag strategy good
```

**Day 5-7: Distribution** 📢
```
User: /marketing:distribute ai-analytics-landing --channels website,email,linkedin,twitter

Channel-Specialist Actions:
├── Website
│   ├── Deploy landing page
│   ├── Set up conversion tracking
│   └── A/B test hero variants
├── Email
│   ├── Schedule sequence
│   ├── Segment audience
│   └── Set up automation triggers
├── LinkedIn
│   ├── Optimize for LinkedIn algorithm
│   ├── Schedule posts for peak times
│   └── Set up sponsored content
└── Twitter
    ├── Create thread versions
    ├── Schedule throughout week
    └── Set up tracking links
```

**Day 30: Compounding** 🔄
```
User: /marketing:compound ai-analytics-launch-campaign

Analyst + System Output:
├── Performance Report
│   ├── 750 signups (150% of goal!)
│   ├── 25% conversion rate
│   ├── Best channel: Email (35% conv.)
│   └── Best message: "Turn data into decisions"
├── Knowledge Base Updates
│   ├── ICP refined: SaaS companies 50-200 emp
│   ├── Messaging: "Turn X into Y" pattern works
│   └── Channel playbook: Email timing optimized
├── Template Library
│   ├── Landing page template saved
│   ├── Email sequence template saved
│   └── Social post templates saved
└── Next Campaign Recommendations
    ├── Use similar messaging framework
    ├── Lead with email (highest conversion)
    └── Test video content next time
```

## 🌅 A Day in the Life

### Morning: Planning & Strategy (30 min)
**9:00 AM** - Check dashboard for campaign performance
**9:15 AM** - Review new campaign requests
**9:30 AM** - Use `/marketing:plan` to scope next quarter's campaigns

### Mid-day: Creation & Review (2 hours)
**10:00 AM** - Copywriter creates landing page for upcoming launch
**11:00 AM** - Reviewer audits yesterday's social posts
**11:30 AM** - Iterate on copy based on reviewer feedback
**12:00 PM** - Create email sequence for nurture campaign

### Afternoon: Distribution & Analysis (1.5 hours)
**2:00 PM** - Channel-specialist deploys approved assets
**2:30 PM** - Set up tracking and monitoring
**3:00 PM** - Analyst reviews last week's campaign data
**3:30 PM** - Document learnings and update templates
**4:00 PM** - Plan tomorrow's priorities

### The Result
- **Morning:** Strategic clarity on what's next
- **Mid-day:** Quality assets created and vetted
- **Afternoon:** Content deployed and performance tracked
- **Continuous:** Knowledge compounds, next campaign gets easier

## 🎯 Quick Reference: When to Use Each Agent

| Task | Agent | Command Example |
|------|-------|-----------------|
| Plan new campaign | @strategist | `/marketing:plan "Launch feature X"` |
| Write content | @copywriter | `/marketing:create blog-post --brief campaign-x` |
| Check quality | @reviewer | `/marketing:review asset-name --check all` |
| Publish content | @channel-specialist | `/marketing:distribute asset --channels linkedin,twitter` |
| Analyze results | @analyst | Part of `/marketing:compound` |

## 🚀 Getting Started Checklist

- [ ] Read [README.md](README.md) for overview
- [ ] Check [COMPARISON.md](COMPARISON.md) to choose Starter vs Full
- [ ] Set up your first campaign with `/marketing:plan`
- [ ] Create your first asset with `/marketing:create`
- [ ] Run your first review with `/marketing:review`
- [ ] Deploy with `/marketing:distribute`
- [ ] Learn and improve with `/marketing:compound`

---

**Remember:** Every campaign makes the next one easier. That's the power of compound marketing.
