# Marketing Review Workflow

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
│  Command:     /marketing:review <asset-id> --check      │
│  Time:        ~10-20 minutes                            │
│  Output:      Review report with score & recommendations│
│  Status:      🔄 In Progress                            │
│  Step:        3 of 5                                    │
└─────────────────────────────────────────────────────────┘
```

---

## 🎯 Purpose
Multi-agent review process for marketing assets before distribution.

---

## 📥 Input Requirements

```yaml
Input:
  - Asset ID (required)
  - Check types (optional: all, messaging, copy, brand, conversion, channel)
  - Marketing brief (auto-loaded)
  - Brand guidelines (auto-loaded)
```

---

## 📤 Output Format

```yaml
Output:
  - Review report with:
    - Overall score (0-100)
    - Pass/fail by category
    - Critical issues (must fix)
    - Recommendations (should fix)
    - Suggestions (could improve)
    - Approval status
```

---

## 👥 Review Agents

### --- 🔍 REVIEWER 1: MESSAGING STRATEGIST ---

**Focus:** Strategic alignment and positioning

- [ ] 🎯 **Value Proposition** - Clear and compelling
- [ ] 📍 **Positioning Clarity** - Easy to understand
- [ ] 🌟 **Unique Differentiation** - Stands out from competitors
- [ ] ⚔️ **Competitive Positioning** - Properly positioned vs alternatives

---

### --- ✏️ REVIEWER 2: COPY EDITOR ---

**Focus:** Grammar, clarity, and readability

- [ ] ✔️ **Grammar & Spelling** - Error-free copy
- [ ] 📖 **Clarity** - Easy to understand
- [ ] 🌊 **Flow** - Smooth sentence structure
- [ ] 🎤 **Active Voice** - Dominant usage
- [ ] 🚫 **Jargon Check** - Minimized or explained

---

### --- 🛡️ REVIEWER 3: BRAND GUARDIAN ---

**Focus:** Brand consistency and guidelines

- [ ] 🎭 **Voice & Tone** - Consistent with guidelines
- [ ] 📋 **Guideline Adherence** - Brand standards met
- [ ] 🎨 **Visual Identity** - Alignment with brand
- [ ] 📝 **Terminology** - Consistent usage
- [ ] 🚫 **Forbidden Words** - None present

---

### --- 🎯 REVIEWER 4: CONVERSION OPTIMIZER ---

**Focus:** Conversion rate optimization

- [ ] 🎯 **CTA Clarity** - Clear and prominent
- [ ] 👁️ **Value Prop Visibility** - Immediately apparent
- [ ] ⭐ **Social Proof** - Properly placed
- [ ] 🚧 **Friction Points** - Identified and addressed
- [ ] 🔄 **Funnel Alignment** - Matches user journey

---

### --- 📱 REVIEWER 5: CHANNEL SPECIALIST ---

**Focus:** Platform-specific optimization

- [ ] 📋 **Platform Best Practices** - Follows guidelines
- [ ] 📐 **Format Compliance** - Meets requirements
- [ ] 📏 **Length Optimization** - Appropriate for channel
- [ ] #️⃣ **Hashtag/Keyword Strategy** - Optimized
- [ ] 📈 **Engagement Patterns** - Aligned with trends

---

## ✅ Review Checklist

### --- 💬 MESSAGING CHECKLIST ---

- [ ] 🎯 Clear value proposition in first 3 seconds
- [ ] 👥 Audience pain points addressed
- [ ] ✨ Benefits, not just features
- [ ] 🌟 Differentiation from competitors
- [ ] ➡️ Clear next step/CTA

### --- ✏️ COPY QUALITY CHECKLIST ---

- [ ] ✔️ No grammar/spelling errors
- [ ] 📊 Readable (Flesch score > 60)
- [ ] ✂️ Concise (no fluff)
- [ ] 🎤 Active voice dominant
- [ ] 🚫 Jargon minimized or explained

### --- 🛡️ BRAND COMPLIANCE CHECKLIST ---

- [ ] 🎭 Voice consistent with guidelines
- [ ] 📝 Terminology matches brand glossary
- [ ] 🚫 No forbidden words/phrases
- [ ] 🎨 Tone appropriate for audience

### --- 🎯 CONVERSION CHECKLIST ---

- [ ] 🎯 Single clear CTA
- [ ] ⏰ Urgency or scarcity (if appropriate)
- [ ] 🛡️ Risk reversal (guarantee, trial)
- [ ] ⭐ Social proof included
- [ ] 💬 Objections addressed

### --- 📱 CHANNEL OPTIMIZATION CHECKLIST ---

- [ ] 📋 Format matches platform
- [ ] 📏 Length within limits
- [ ] #️⃣ Keywords/hashtags optimized
- [ ] 👁️ Preview text optimized
- [ ] 📱 Mobile-friendly

---

## 📊 Review Report Format

```
┌─────────────────────────────────────────────────────────┐
│  📊 REVIEW REPORT                                       │
├─────────────────────────────────────────────────────────┤
│  Asset: [Asset Name]                                    │
│  Overall Score: [XX/100]                                │
│  Status: [✅ Approved / 🔄 Approved w/ Revisions / ❌   │
│  Rejected]                                              │
├─────────────────────────────────────────────────────────┤
│  CATEGORY SCORES:                                       │
│  💬 Messaging:     [XX/100] [✅/⚠️/❌]                   │
│  ✏️ Copy Quality:  [XX/100] [✅/⚠️/❌]                   │
│  🛡️ Brand:         [XX/100] [✅/⚠️/❌]                   │
│  🎯 Conversion:    [XX/100] [✅/⚠️/❌]                   │
│  📱 Channel:       [XX/100] [✅/⚠️/❌]                   │
├─────────────────────────────────────────────────────────┤
│  🔴 CRITICAL (Must Fix):                                │
│     - [Issue 1]                                         │
│     - [Issue 2]                                         │
│                                                         │
│  🟡 RECOMMENDATIONS (Should Fix):                       │
│     - [Recommendation 1]                                │
│     - [Recommendation 2]                                │
│                                                         │
│  🟢 SUGGESTIONS (Could Improve):                        │
│     - [Suggestion 1]                                    │
│     - [Suggestion 2]                                    │
└─────────────────────────────────────────────────────────┘
```

---

## 💡 Usage Examples

```bash
# Full review
/marketing:review landing-page-v1 --check all

# Focused review
/marketing:review email-sequence-v2 --check messaging,conversion

# Brand audit only
/marketing:review social-posts-v1 --check brand
```

---

## ✅ Post-Workflow

After completion:

| Status | Action |
|--------|--------|
| ✅ **Approved** | Asset moves to **Distribute** workflow |
| 🔄 **Approved w/ Revisions** | Returns to **Create** with feedback |
| ❌ **Rejected** | Returns to **Create** for major rework |

1. ✅ Review report attached to asset
2. ✅ Feedback documented for learning
3. 🔄 Next step depends on approval status

---

## ⚠️ Important Notes

> ⚠️ **Critical Issues:** Must be resolved before approval. No exceptions.

> 💡 **Best Practice:** Be specific in feedback. Reference exact guidelines.

> 🎯 **Quality Standards:** Maintain consistent standards across all reviews.

---

## 🔗 Workflow Navigation

```
📋 Plan ✅ → ✍️ Create ✅ → 🔍 Review 🔄 → 📢 Distribute ⏳ → 🔄 Compound ⏳
                                              ↑
                                    Run: /marketing:distribute <asset-id>
```
