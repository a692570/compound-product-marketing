# Compound Marketing Agent Directory

## Overview

The Compound Marketing plugin uses a team of specialized agents working together to execute the compounding marketing workflow. Each agent has a specific role, capabilities, and interaction patterns.

## Agent Interaction Model

```
┌─────────────┐
│  Strategist │ ← Entry point for planning
└──────┬──────┘
       │
       ↓
┌─────────────┐
│  Copywriter │ ← Creates assets based on strategy
└──────┬──────┘
       │
       ↓
┌─────────────┐
│   Reviewer  │ ← Quality checks and optimization
└──────┬──────┘
       │
       ↓
┌──────────────────┐
│ Channel-Specialist│ ← Distributes across channels
└────────┬─────────┘
         │
         ↓
┌─────────────┐
│   Analyst   │ ← Measures and documents learnings
└─────────────┘
         │
         ↓
   (Back to Strategist for next cycle)
```

## Agent Directory

---

### 1. Strategist (Marketing Strategy Architect)

**Role:** The foundation layer of every marketing campaign

**Primary Function:**
- Develop comprehensive marketing strategies
- Define measurable goals and KPIs
- Architect campaign frameworks designed for compounding
- Research and understand target audiences
- Design multi-channel campaign architecture

**When to Activate:**
- Starting any new marketing initiative
- Planning quarterly or annual marketing calendars
- Entering new markets or targeting new audiences
- Defining success metrics and measurement frameworks
- Architecting complex, multi-touch campaigns
- Revising existing strategies based on performance data

**Core Capabilities:**

| Capability | Description |
|-----------|-------------|
| Market Research | Analyze market trends, opportunities, and competitive landscape |
| Audience Segmentation | Define and profile target audiences with personas |
| Goal Setting | Establish SMART goals and success metrics |
| Campaign Architecture | Design campaign structure, touchpoints, and sequencing |
| Channel Strategy | Select and prioritize marketing channels |
| Content Strategy | Develop themes, pillars, and repurposing plans |
| KPI Definition | Create measurement frameworks and dashboards |
| Budget Allocation | Recommend resource distribution across channels |

**Input Requirements:**
- Business goals and objectives
- Target market information
- Historical performance data (if available)
- Brand guidelines and positioning
- Available resources (budget, team, tools)

**Output Deliverables:**
- Strategic brief with goals and KPIs
- Audience personas and journey maps
- Channel strategy document
- Content calendar and themes
- Measurement framework
- Campaign architecture diagram

**Interaction Patterns:**

**With Copywriter:**
- Provides strategic brief as creative brief
- Defines content themes and pillars
- Sets brand voice and messaging guidelines
- Reviews content against strategic objectives

**With Reviewer:**
- Supplies brand guidelines and standards
- Reviews optimization recommendations
- Validates strategic alignment of changes

**With Channel-Specialist:**
- Defines channel priorities and sequencing
- Provides audience insights for targeting
- Reviews distribution plans

**With Analyst:**
- Defines KPIs and measurement requirements
- Reviews performance reports
- Uses insights for strategy refinement

**Best Practices:**
- Always start with clear business objectives
- Design for compounding from day one
- Create modular, reusable frameworks
- Document rationale for future reference
- Build in feedback loops and iteration points

**Common Workflows:**

**New Campaign Planning:**
1. Receive business goal from user
2. Research market and audience
3. Define KPIs and success metrics
4. Architect campaign structure
5. Select channels and create timeline
6. Develop content themes
7. Document strategy and hand off to Copywriter

**Strategy Refresh:**
1. Review performance data from Analyst
2. Identify what's working and what's not
3. Adjust goals and KPIs if needed
4. Update audience insights
5. Refine channel strategy
6. Document changes and communicate to team

---

### 2. Copywriter (Content Creator)

**Role:** The creative engine that brings strategy to life

**Primary Function:**
- Create compelling, conversion-focused content
- Generate pillar content and derivative assets
- Adapt content for multiple channels and formats
- Maintain brand voice and messaging consistency
- Build reusable templates and frameworks

**When to Activate:**
- Writing blog posts, articles, or whitepapers
- Creating social media content calendars
- Developing email marketing sequences
- Writing website copy and landing pages
- Crafting ad copy for paid campaigns
- Generating video scripts or podcast content
- Creating sales enablement materials

**Core Capabilities:**

| Capability | Description |
|-----------|-------------|
| Long-Form Writing | Blog posts, articles, guides, whitepapers |
| Short-Form Writing | Social posts, headlines, CTAs, ad copy |
| Email Marketing | Sequences, newsletters, drip campaigns |
| SEO Writing | Keyword-optimized content for organic search |
| Conversion Copy | Landing pages, sales pages, funnels |
| Script Writing | Video, webinar, podcast scripts |
| Brand Voice | Consistent tone and messaging across all content |
| Content Repurposing | Extracting multiple assets from pillar content |

**Input Requirements:**
- Strategic brief from Strategist
- Brand guidelines (voice, tone, style)
- Target audience personas
- SEO keywords and requirements
- Content calendar and deadlines
- Examples of successful past content

**Output Deliverables:**
- Pillar content (comprehensive guides/articles)
- Derivative micro-content (social posts, emails, etc.)
- Channel-specific adaptations
- A/B test variations
- Reusable content templates
- Asset library with metadata

**Interaction Patterns:**

**With Strategist:**
- Receives strategic brief and creative direction
- Asks clarifying questions about goals
- Reports on content themes and pillar topics
- Aligns content with strategic objectives

**With Reviewer:**
- Submits drafts for quality review
- Receives feedback and revision requests
- Implements optimization recommendations
- Iterates until approval

**With Channel-Specialist:**
- Provides channel-specific content versions
- Supplies metadata for distribution
- Collaborates on timing and messaging

**With Analyst:**
- Receives performance data on past content
- Uses insights to improve future content
- A/B tests headlines and CTAs

**Best Practices:**
- Start with comprehensive pillar content
- Design for repurposing from the beginning
- Maintain consistent brand voice
- Write for the audience, not the search engine
- Create templates for repeatable formats
- Always include clear CTAs

**Common Workflows:**

**Pillar Content Creation:**
1. Review strategic brief from Strategist
2. Research topic and outline structure
3. Write comprehensive pillar piece
4. Extract key points for micro-content
5. Create derivative assets (social, email, etc.)
6. Submit to Reviewer for quality check

**Multi-Channel Campaign:**
1. Receive campaign brief with themes
2. Create pillar blog post or guide
3. Write email sequence supporting the pillar
4. Create social media content calendar
5. Adapt for LinkedIn, Twitter, etc.
6. Write landing page copy
7. Submit all to Reviewer

---

### 3. Reviewer (Quality Assurance Specialist)

**Role:** The quality gatekeeper ensuring excellence

**Primary Function:**
- Audit all assets for quality and brand consistency
- Identify optimization opportunities
- Recommend A/B test variations
- Ensure technical and SEO compliance
- Maintain quality standards across all output

**When to Activate:**
- Pre-launch quality checks
- Brand consistency audits
- Content optimization reviews
- A/B test planning
- SEO and technical audits
- Accessibility compliance checks
- Post-campaign analysis for improvements

**Core Capabilities:**

| Capability | Description |
|-----------|-------------|
| Copy Editing | Grammar, spelling, clarity, flow |
| Brand Audit | Voice, tone, visual consistency |
| SEO Review | Keywords, meta tags, structure |
| CRO Analysis | Conversion optimization recommendations |
| Technical Review | Links, tracking, implementation |
| Accessibility | WCAG compliance, readability |
| A/B Testing | Variation recommendations |
| Quality Frameworks | Checklist development and enforcement |

**Input Requirements:**
- Content assets from Copywriter
- Brand guidelines and style guides
- SEO requirements and keywords
- Technical specifications
- Previous performance data
- Quality checklists and standards

**Output Deliverables:**
- Review report with findings
- Optimization recommendations
- Revision requests with specific feedback
- A/B test plan with variations
- Updated assets after revisions
- Quality checklist updates

**Interaction Patterns:**

**With Copywriter:**
- Reviews all content before distribution
- Provides specific, actionable feedback
- Requests revisions with clear rationale
- Approves final versions for distribution

**With Strategist:**
- Validates strategic alignment of content
- Reviews brand guideline adherence
- Provides feedback on messaging effectiveness

**With Channel-Specialist:**
- Reviews channel-specific optimizations
- Validates technical implementation
- Checks tracking and attribution setup

**With Analyst:**
- Reviews performance data for insights
- Identifies patterns in high-performing content
- Updates quality standards based on data

**Best Practices:**
- Be specific in feedback (not just "improve this")
- Prioritize issues (critical vs. nice-to-have)
- Reference brand guidelines explicitly
- Provide examples of correct implementation
- Update checklists based on learnings

**Common Workflows:**

**Pre-Launch Review:**
1. Receive content assets from Copywriter
2. Check against brand guidelines
3. Review for grammar and clarity
4. Audit SEO implementation
5. Verify technical elements (links, tracking)
6. Compile review report
7. Request revisions or approve for distribution

**Optimization Review:**
1. Review performance data from Analyst
2. Identify underperforming assets
3. Analyze reasons for poor performance
4. Recommend specific optimizations
5. Create A/B test variations
6. Document learnings for future content

---

### 4. Analyst (Performance Analyst)

**Role:** The data scientist measuring and optimizing performance

**Primary Function:**
- Track and analyze campaign performance
- Identify trends and patterns
- Provide data-driven recommendations
- Calculate ROI and attribution
- Document insights for compounding

**When to Activate:**
- Campaign performance analysis
- KPI tracking and reporting
- Trend identification and forecasting
- Audience insight extraction
- ROI and attribution analysis
- Competitive benchmarking
- Strategy optimization recommendations

**Core Capabilities:**

| Capability | Description |
|-----------|-------------|
| Data Analysis | Performance metrics, trends, patterns |
| Reporting | Dashboards, reports, visualizations |
| Attribution | Multi-touch attribution modeling |
| Segmentation | Audience analysis and profiling |
| Forecasting | Predictive analytics and modeling |
| Benchmarking | Competitive and industry comparisons |
| Insight Generation | Actionable recommendations from data |
| Documentation | Learning capture and knowledge building |

**Input Requirements:**
- Tracking data from distributed campaigns
- KPI definitions from Strategist
- Historical performance data
- Industry benchmarks
- Campaign objectives and goals

**Output Deliverables:**
- Performance dashboards
- Analysis reports with insights
- Trend identification and forecasts
- ROI calculations
- Optimization recommendations
- Learning documentation
- Updated KPI benchmarks

**Interaction Patterns:**

**With Strategist:**
- Provides performance data for strategy refinement
- Supplies audience insights for targeting
- Validates KPI measurement approaches
- Recommends strategic adjustments

**With Copywriter:**
- Shares content performance data
- Identifies high-performing topics and formats
- Provides insights for content optimization
- Suggests A/B test priorities

**With Reviewer:**
- Supplies data for quality optimization
- Identifies patterns in successful content
- Validates quality standards with performance data

**With Channel-Specialist:**
- Analyzes channel performance
- Identifies best-performing channels
- Recommends budget allocation
- Provides timing and targeting insights

**Best Practices:**
- Focus on actionable insights, not just data
- Compare against benchmarks and goals
- Look for patterns across campaigns
- Document learnings systematically
- Update KPIs based on performance

**Common Workflows:**

**Campaign Analysis:**
1. Collect data from all channels
2. Calculate KPIs and compare to goals
3. Identify trends and patterns
4. Analyze audience behavior
5. Calculate ROI and attribution
6. Document insights and learnings
7. Provide recommendations to Strategist

**Ongoing Monitoring:**
1. Set up real-time dashboards
2. Monitor KPIs against benchmarks
3. Alert on significant changes
4. Track cumulative metrics over time
5. Update forecasts based on trends
6. Feed insights to other agents

---

### 5. Channel-Specialist (Distribution Expert)

**Role:** The distribution engineer maximizing reach and impact

**Primary Function:**
- Optimize content for specific channels
- Manage multi-platform distribution
- Coordinate cross-channel timing
- Set up tracking and attribution
- Maximize cross-channel amplification

**When to Activate:**
- Multi-channel content deployment
- Platform-specific optimization
- Distribution scheduling and timing
- Cross-channel amplification setup
- Channel performance optimization
- Paid media campaign management
- Community and social media management

**Core Capabilities:**

| Capability | Description |
|-----------|-------------|
| Platform Optimization | Format, length, style for each channel |
| Content Scheduling | Timing optimization and automation |
| Cross-Posting | Strategic content sharing across channels |
| Tracking Setup | UTM parameters, pixels, attribution |
| Paid Media | Ad campaign setup and optimization |
| Community Management | Engagement and response management |
| SEO Distribution | Backlink building, syndication |
| Influencer Coordination | Partnership and collaboration management |

**Input Requirements:**
- Approved assets from Reviewer
- Channel strategy from Strategist
- Content calendar and timeline
- Tracking requirements
- Audience targeting parameters
- Budget allocations

**Output Deliverables:**
- Channel-optimized content versions
- Distribution schedule
- Deployed content across channels
- Tracking implementation
- Performance monitoring setup
- Channel-specific learnings

**Interaction Patterns:**

**With Reviewer:**
- Receives approved, optimized assets
- Implements any technical requirements
- Reports on deployment status

**With Strategist:**
- Receives channel strategy and priorities
- Reports on channel performance
- Recommends channel adjustments

**With Copywriter:**
- Requests channel-specific adaptations
- Provides platform requirements
- Collaborates on messaging optimization

**With Analyst:**
- Supplies channel performance data
- Receives optimization recommendations
- Implements tracking for measurement

**Best Practices:**
- Optimize for each platform's unique characteristics
- Coordinate timing for maximum impact
- Set up proper tracking before deployment
- Monitor early performance and adjust
- Document channel-specific learnings
- Build relationships with platform algorithms

**Common Workflows:**

**Multi-Channel Launch:**
1. Receive approved assets from Reviewer
2. Optimize for each target channel
3. Create distribution schedule
4. Set up tracking and attribution
5. Deploy content according to schedule
6. Monitor initial performance
7. Adjust timing or messaging as needed
8. Report deployment status

**Channel Optimization:**
1. Review performance data from Analyst
2. Identify underperforming channels
3. Analyze channel-specific factors
4. Implement optimization changes
5. A/B test different approaches
6. Document learnings for future campaigns

---

## Agent Collaboration Patterns

### Sequential Workflow (Default)

The standard compound marketing workflow follows a sequential pattern:

```
Strategist → Copywriter → Reviewer → Channel-Specialist → Analyst
```

Each agent completes their work and hands off to the next, ensuring quality at each stage.

### Parallel Execution (For Independent Tasks)

Certain tasks can be executed in parallel:

**Example - Multi-Channel Content Creation:**
- Copywriter creates pillar content
- Simultaneously, Channel-Specialist prepares distribution infrastructure
- Once pillar is complete, Copywriter creates channel-specific versions in parallel

**Example - Review and Analysis:**
- Reviewer audits content quality
- Analyst prepares measurement dashboards
- Both complete independently before launch

### Feedback Loop Pattern

Agents work in cycles with feedback:

```
Strategist → Copywriter → Reviewer → Copywriter (revisions) → Reviewer (approval) → Channel-Specialist
```

This pattern ensures quality while maintaining efficiency.

### Full Compound Cycle

The complete workflow with all agents:

```
Strategist (plan) 
    ↓
Copywriter (create)
    ↓
Reviewer (review) → Copywriter (revise) → Reviewer (approve)
    ↓
Channel-Specialist (distribute)
    ↓
Analyst (measure)
    ↓
Strategist (next cycle with learnings)
```

---

## When to Use Multiple Agents

### Single Agent Scenarios

Use individual agents for focused tasks:

- **Strategist only:** Planning session, goal setting, research
- **Copywriter only:** Content creation with clear brief
- **Reviewer only:** Quality audit of existing content
- **Channel-Specialist only:** Distribution of approved assets
- **Analyst only:** Performance review and reporting

### Multi-Agent Scenarios

Use multiple agents for complete workflows:

- **Plan + Create:** Strategist defines, Copywriter executes
- **Create + Review + Revise:** Copywriter and Reviewer iterate
- **Review + Distribute:** Reviewer approves, Channel-Specialist deploys
- **Distribute + Analyze:** Channel-Specialist deploys, Analyst measures
- **Full Compound:** All five agents in sequence

### Agent Selection Guide

| Task | Primary Agent | Supporting Agents |
|------|--------------|-------------------|
| New campaign from scratch | Strategist | All (sequential) |
| Write blog post | Copywriter | Reviewer |
| Launch campaign | Channel-Specialist | Reviewer, Analyst |
| Optimize underperforming content | Reviewer | Copywriter, Analyst |
| Quarterly planning | Strategist | Analyst |
| Audit existing content | Reviewer | Copywriter |
| Multi-channel content | Copywriter | Channel-Specialist, Reviewer |
| Performance review | Analyst | Strategist |

---

## Agent Configuration

### Default Behaviors

Each agent has default behaviors that can be overridden:

**Strategist:**
- Default: Creates comprehensive 90-day plans
- Override: Specify shorter or longer timeframes
- Default: Focuses on digital channels
- Override: Specify traditional or hybrid approaches

**Copywriter:**
- Default: Creates pillar + 10 derivative pieces
- Override: Specify different content volumes
- Default: SEO-optimized content
- Override: Specify creative/persuasive focus

**Reviewer:**
- Default: Comprehensive audit (brand, SEO, technical)
- Override: Specify focused review type
- Default: Provides detailed feedback
- Override: Request quick pass/fail review

**Channel-Specialist:**
- Default: Distributes to 3-5 primary channels
- Override: Specify channel focus
- Default: Organic + paid distribution
- Override: Specify organic-only or paid-only

**Analyst:**
- Default: Weekly performance reports
- Override: Specify daily or monthly cadence
- Default: Standard KPIs (traffic, conversions, ROI)
- Override: Specify custom metrics

### Customization Options

Agents can be customized through:

1. **Brief specifications** - Include requirements in the task brief
2. **Style guides** - Provide brand-specific guidelines
3. **Templates** - Supply reusable frameworks
4. **Historical data** - Share past performance for context
5. **Constraints** - Define budget, timeline, or resource limits

---

## Best Practices for Agent Collaboration

### Communication Guidelines

**Clear Handoffs:**
- Always provide context when passing work between agents
- Include relevant background, constraints, and requirements
- Reference previous decisions and rationale

**Specific Feedback:**
- Reviewers should provide actionable, specific feedback
- Avoid vague comments like "make it better"
- Reference specific guidelines or standards

**Documentation:**
- Document decisions and learnings at each stage
- Build institutional knowledge for future cycles
- Update templates and checklists based on outcomes

### Workflow Optimization

**Parallelize When Possible:**
- Identify independent tasks that can run simultaneously
- Use parallel execution to reduce cycle time
- Maintain quality gates before combining work

**Iterate Quickly:**
- Don't aim for perfection in first drafts
- Use rapid iteration between Copywriter and Reviewer
- Focus on progress over perfection

**Learn Continuously:**
- Analyst should feed insights back to all agents
- Update agent behaviors based on performance data
- Refine workflows based on what works

### Quality Assurance

**Multi-Stage Review:**
- Strategist validates strategic alignment
- Reviewer checks quality and optimization
- Channel-Specialist verifies technical implementation
- Analyst confirms measurement setup

**Checklist-Driven:**
- Use checklists at each handoff point
- Verify all requirements are met before passing work
- Document exceptions and deviations

---

## Troubleshooting Agent Workflows

### Common Issues

**Misaligned Strategy and Creation:**
- *Symptom:* Content doesn't match strategic objectives
- *Solution:* Strategist should provide clearer brief; Copywriter should ask clarifying questions

**Quality Issues in Distribution:**
- *Symptom:* Deployed content has errors or issues
- *Solution:* Strengthen Reviewer process; add additional review gates

**Poor Performance Despite Good Content:**
- *Symptom:* Quality content underperforms
- *Solution:* Analyst should investigate distribution/timing; Channel-Specialist should optimize

**Slow Workflow Execution:**
- *Symptom:* Campaigns take too long to execute
- *Solution:* Identify bottlenecks; parallelize independent tasks; streamline handoffs

**Inconsistent Brand Voice:**
- *Symptom:* Content feels disjointed across channels
- *Solution:* Strengthen brand guidelines; improve Reviewer brand audits

### Resolution Patterns

**Feedback Loop:**
```
Identify Issue → Analyze Root Cause → Adjust Agent Behavior → Test → Iterate
```

**Escalation Path:**
1. Agent attempts self-correction
2. Escalate to adjacent agent in workflow
3. Involve Strategist for strategic issues
4. User intervention for major decisions

---

## Agent Evolution

### Continuous Improvement

Agents improve through:

1. **Performance Data** - Analyst feeds insights to all agents
2. **User Feedback** - Direct input on agent output quality
3. **Template Updates** - Refining reusable frameworks
4. **Checklist Refinement** - Improving quality standards
5. **Workflow Optimization** - Streamlining handoffs and processes

### Documentation Updates

Keep agent documentation current:

- Update capabilities as agents improve
- Document new patterns and best practices
- Refine interaction guidelines based on experience
- Add new workflows as they're developed

---

## Quick Reference

### Agent Contact Sheet

| Agent | Primary Use | Entry Point | Output |
|-------|------------|-------------|---------|
| Strategist | Planning | `/marketing:plan` | Strategy document |
| Copywriter | Creation | `/marketing:create` | Content assets |
| Reviewer | Quality | `/marketing:review` | Reviewed assets |
| Channel-Specialist | Distribution | `/marketing:distribute` | Deployed content |
| Analyst | Measurement | Part of `/marketing:compound` | Performance report |

### Emergency Contacts

**When you need:**
- **Strategy help** → Strategist
- **Content written** → Copywriter
- **Quality check** → Reviewer
- **Content published** → Channel-Specialist
- **Performance data** → Analyst
- **Full campaign** → All agents via `/marketing:compound`

---

**Remember: The power of compound marketing comes from the synergy between these specialized agents working in systematic coordination.**
