# Marketing Create Workflow

<!-- PROGRESS BAR -->
```
📋 Plan → ✍️ Create → 🔍 Review → 📢 Distribute → 🔄 Compound
               ↑
            You are here
```

<!-- QUICK REFERENCE BOX -->
```
┌─────────────────────────────────────────────────────────┐
│  🚀 Quick Reference                                      │
│  ─────────────────────────────────────────────────────  │
│  Command:     /marketing:create <asset-type> --brief    │
│  Time:        ~15-30 minutes per asset                  │
│  Output:      Marketing assets (multiple formats)       │
│  Status:      🔄 In Progress                            │
│  Step:        2 of 5                                    │
└─────────────────────────────────────────────────────────┘
```

---

## 🎯 Purpose
Generate marketing assets based on approved marketing briefs.

---

## 📥 Input Requirements

```yaml
Input:
  - Marketing brief ID (required)
  - Asset type (required)
  - Brand guidelines (auto-loaded)
  - Target audience personas (auto-loaded)
```

---

## 📤 Output Format

```yaml
Output:
  - Primary asset (ready to use)
  - 2-3 A/B variations
  - Component breakdown
  - Channel-specific adaptations
  - Location: knowledge-base/assets/
```

---

## 🎨 Supported Asset Types

| Asset Type | Description | Typical Time |
|------------|-------------|--------------|
| 🌐 `landing-page` | Full landing page copy and structure | 20-30 min |
| 📧 `email-sequence` | Multi-email nurture or launch sequence | 25-35 min |
| 📱 `social-posts` | Platform-optimized social media content | 15-20 min |
| 🎯 `ad-copy` | Paid advertising copy (Google, Meta, LinkedIn) | 15-25 min |
| 📝 `blog-post` | Long-form content with SEO optimization | 30-45 min |
| 🎬 `video-script` | Script for promotional or educational video | 20-30 min |
| 📊 `sales-deck` | Presentation deck for sales enablement | 25-35 min |
| 🏆 `case-study` | Customer success story format | 20-30 min |

---

## 📝 Workflow Steps

### --- 📖 STEP 1/4: BRIEF REVIEW ---

**Status:** 🔄 In Progress

Load and analyze marketing brief:

- [ ] 📂 **Load Brief** - Retrieve from knowledge base
- [ ] 🔍 **Extract Key Info** - Messaging, audience, objectives
- [ ] 🎨 **Identify Brand Voice** - Load guidelines
- [ ] 📋 **Check Templates** - Look for existing patterns

---

### --- ✍️ STEP 2/4: ASSET GENERATION ---

**Status:** ⏳ Pending

Create marketing assets:

- [ ] 📄 **Apply Template** - Use appropriate pattern/framework
- [ ] 🎲 **Generate Variations** - Create 2-3 A/B options
- [ ] 🎭 **Ensure Brand Consistency** - Voice and tone alignment
- [ ] 📊 **Channel Optimization** - Format for target channels
- [ ] 🎯 **Include Components** - Headlines, CTAs, social proof

---

### --- ✔️ STEP 3/4: QUALITY CHECK ---

**Status:** ⏳ Pending

Pre-submission validation:

- [ ] ✅ **Brief Alignment** - Verify objectives match
- [ ] 💬 **Messaging Consistency** - Check voice/tone
- [ ] 🎯 **CTA Clarity** - Clear call-to-actions present
- [ ] 📏 **Format Validation** - Length and constraints met
- [ ] 🎨 **Brand Voice Check** - Guidelines adherence

---

### --- 📦 STEP 4/4: OUTPUT PACKAGE ---

**Status:** ⏳ Pending

Generate complete asset package:

#### 📦 Package Contents:

| Component | Status |
|-----------|--------|
| 🎯 Primary Asset | ⏳ Pending |
| 🎲 A/B Variations (2-3) | ⏳ Pending |
| 🧩 Component Breakdown | ⏳ Pending |
| 📱 Channel Adaptations | ⏳ Pending |
| 📝 Asset Brief Summary | ⏳ Pending |

---

## 📂 Available Templates

```
templates/
├── landing-page.md
├── email-sequence.md
├── social-posts.md
├── ad-copy.md
├── blog-post.md
├── video-script.md
├── sales-deck.md
└── case-study.md
```

---

## 💡 Usage Examples

```bash
# Create landing page
/marketing:create landing-page --brief feature-x-launch

# Create email sequence
/marketing:create email-sequence --brief onboarding-optimization

# Create social posts
/marketing:create social-posts --brief product-announcement

# Create blog post
/marketing:create blog-post --brief thought-leadership-topic
```

---

## ✅ Post-Workflow

After completion:
1. ✅ Assets saved to `knowledge-base/assets/`
2. ✅ Queued for **Review** workflow
3. ✅ Asset ID generated for tracking
4. 🔄 Next step: `/marketing:review <asset-id>`

---

## ⚠️ Important Notes

> ⚠️ **Quality Gate:** All assets must pass internal quality check before review submission.

> 💡 **Best Practice:** Create pillar content first, then extract derivative micro-content.

> 🎯 **A/B Testing:** Always provide 2-3 variations for testing.

---

## 🔗 Workflow Navigation

```
📋 Plan ✅ → ✍️ Create 🔄 → 🔍 Review ⏳ → 📢 Distribute ⏳ → 🔄 Compound ⏳
                                    ↑
                          Run: /marketing:review <asset-id>
```
