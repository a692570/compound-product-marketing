# Marketing Distribute Workflow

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
│  Command:     /marketing:distribute <asset-id>          │
│  Time:        ~15-25 minutes                            │
│  Output:      Distribution plan + deployed content      │
│  Status:      🔄 In Progress                            │
│  Step:        4 of 5                                    │
└─────────────────────────────────────────────────────────┘
```

---

## 🎯 Purpose
Optimize assets for specific channels and coordinate deployment.

---

## 📥 Input Requirements

```yaml
Input:
  - Asset ID (required)
  - Channel list (required)
  - Approved asset from Review workflow
  - Channel strategy from Plan workflow
  - Tracking requirements
```

---

## 📤 Output Format

```yaml
Output:
  - Channel-specific asset versions
  - Publishing schedule
  - Tracking setup (UTMs, pixels)
  - Engagement monitoring plan
  - Budget allocation (if paid)
  - Success metrics by channel
```

---

## 📢 Supported Channels

### --- 🏠 OWNED CHANNELS ---

| Channel | Description | Priority |
|---------|-------------|----------|
| 🌐 `website` | Landing pages, blog, product pages | High |
| 📧 `email` | Newsletters, sequences, transactional | High |
| 📝 `blog` | Company blog, Medium, Substack | Medium |
| 👥 `community` | Discord, Slack, forums | Medium |
| 📚 `docs` | Documentation, README, help center | Low |

### --- 📱 SOCIAL CHANNELS ---

| Channel | Description | Best For |
|---------|-------------|----------|
| 🐦 `twitter` | Posts, threads, polls | B2B, tech |
| 💼 `linkedin` | Posts, articles, newsletters | B2B, professional |
| 📘 `facebook` | Posts, stories, groups | B2C, broad |
| 📸 `instagram` | Posts, stories, reels | Visual, B2C |
| 🎵 `tiktok` | Short-form video | Gen Z, viral |
| 📺 `youtube` | Long-form video, shorts | Educational |

### --- 💰 PAID CHANNELS ---

| Channel | Description | Targeting |
|---------|-------------|-----------|
| 🔍 `google-ads` | Search, display, YouTube | Intent-based |
| 👥 `meta-ads` | Facebook, Instagram | Demographic |
| 💼 `linkedin-ads` | Sponsored content, messages | Professional |
| 🐦 `twitter-ads` | Promoted tweets | Interest-based |
| 🔴 `reddit-ads` | Subreddit targeting | Niche |
| 🌐 `programmatic` | Display networks | Retargeting |

### --- 🤝 PARTNER CHANNELS ---

| Channel | Description | Use Case |
|---------|-------------|----------|
| 📰 `pr` | Press releases, media outreach | Launch, news |
| ⭐ `influencer` | Creator partnerships | Awareness |
| 🤝 `affiliate` | Partner promotions | Performance |
| 🔗 `integration` | Partner co-marketing | Ecosystem |

---

## 📝 Workflow Steps

### --- 📊 STEP 1/4: CHANNEL ANALYSIS ---

**Status:** 🔄 In Progress

Analyze channel requirements and opportunities:

- [ ] 📋 **Review Requirements** - Channel-specific needs
- [ ] 👥 **Audience Overlap** - Check target alignment
- [ ] 📈 **Performance History** - Past channel data
- [ ] ⏰ **Optimal Timing** - Best posting times
- [ ] ⚔️ **Competitive Presence** - Market analysis

---

### --- 🎨 STEP 2/4: ASSET ADAPTATION ---

**Status:** ⏳ Pending

Customize assets for each channel:

- [ ] 📐 **Resize/Reformat** - Fit channel specs
- [ ] ✂️ **Optimize Copy Length** - Platform-appropriate
- [ ] 🎯 **Adjust CTAs** - Platform-specific actions
- [ ] 🎨 **Create Variations** - Platform-optimized versions
- [ ] 🖼️ **Generate Creatives** - Images, thumbnails, videos

---

### --- 📅 STEP 3/4: SCHEDULING ---

**Status:** ⏳ Pending

Plan deployment timeline:

- [ ] ⏰ **Optimal Timing** - Best times for each channel
- [ ] 🔄 **Sequence Rollout** - Multi-channel coordination
- [ ] 🌍 **Time Zone Consideration** - Global audience
- [ ] 👀 **Engagement Monitoring** - Watch plan
- [ ] 🔗 **Tracking URLs** - UTM parameters setup

---

### --- 🚀 STEP 4/4: DEPLOYMENT ---

**Status:** ⏳ Pending

Execute distribution:

- [ ] ✅ **Publishing Checklist** - Pre-flight verification
- [ ] 🧪 **A/B Tests** - Set up if applicable
- [ ] 📊 **Tracking Setup** - Analytics configuration
- [ ] 📤 **Queue Posts** - Schedule for publishing
- [ ] 🔔 **Monitoring Alerts** - Enable notifications

---

## 📋 Channel Optimization Rules

### --- 🐦 TWITTER/X ---

```yaml
Twitter:
  Max Length: 280 characters (or thread)
  Hashtags: 2-3 max
  Visuals: +35% engagement
  Best Times: Tue-Thu 9am-11am
  Status: ⏳ Pending
```

### --- 💼 LINKEDIN ---

```yaml
LinkedIn:
  Tone: Professional
  Max Length: 1300 characters for posts
  Format: Native video performs best
  Best Times: Tue-Thu 8am-10am
  Status: ⏳ Pending
```

### --- 📧 EMAIL ---

```yaml
Email:
  Subject Line: 40-50 characters
  Preview Text: 80-100 characters
  Design: Mobile-first
  Best Times: Tue-Thu 10am-11am
  Status: ⏳ Pending
```

### --- 🌐 LANDING PAGES ---

```yaml
Landing Pages:
  Load Time: < 3 seconds
  CTA: Above-fold
  Design: Mobile-responsive
  Elements: Social proof visible
  Status: ⏳ Pending
```

---

## 💡 Usage Examples

```bash
# Multi-channel distribution
/marketing:distribute feature-x-landing --channels website,email,linkedin,twitter

# Content distribution
/marketing:distribute case-study --channels blog,linkedin,email,pr

# Social-only
/marketing:distribute product-announcement --channels twitter,linkedin,facebook
```

---

## ✅ Post-Workflow

After completion:
1. ✅ Deployment executed or queued
2. ✅ Tracking enabled for all channels
3. ✅ Performance data feeds into **Compound** workflow
4. 🔄 Next step: `/marketing:compound <campaign-id>`

---

## ⚠️ Important Notes

> ⚠️ **Tracking:** Always set up tracking BEFORE deployment. No exceptions.

> 💡 **Best Practice:** Optimize for each platform's unique characteristics.

> 🎯 **Timing:** Coordinate timing for maximum cross-channel impact.

---

## 🔗 Workflow Navigation

```
📋 Plan ✅ → ✍️ Create ✅ → 🔍 Review ✅ → 📢 Distribute 🔄 → 🔄 Compound ⏳
                                                            ↑
                                                  Run: /marketing:compound <campaign-id>
```
