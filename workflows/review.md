# Marketing Review Workflow

## Purpose
Multi-agent review process for marketing assets before distribution.

## Usage
```
/marketing:review <asset-id> --check <check-types>
```

## Review Agents

### 1. Messaging Strategist
- Checks alignment with value proposition
- Validates positioning clarity
- Ensures unique differentiation
- Reviews competitive positioning

### 2. Copy Editor
- Grammar and spelling
- Clarity and readability
- Sentence structure and flow
- Active voice usage
- Jargon and complexity check

### 3. Brand Guardian
- Voice and tone consistency
- Brand guideline adherence
- Visual identity alignment
- Terminology consistency
- Forbidden words check

### 4. Conversion Optimizer
- CTA clarity and prominence
- Value proposition visibility
- Social proof placement
- Friction points identification
- Funnel alignment

### 5. Channel Specialist
- Platform-specific best practices
- Format compliance
- Length optimization
- Hashtag/keyword strategy
- Engagement pattern alignment

## Review Checklist

### Messaging
- [ ] Clear value proposition in first 3 seconds
- [ ] Audience pain points addressed
- [ ] Benefits, not just features
- [ ] Differentiation from competitors
- [ ] Clear next step/CTA

### Copy Quality
- [ ] No grammar/spelling errors
- [ ] Readable (Flesch score > 60)
- [ ] Concise (no fluff)
- [ ] Active voice dominant
- [ ] Jargon minimized or explained

### Brand Compliance
- [ ] Voice consistent with guidelines
- [ ] Terminology matches brand glossary
- [ ] No forbidden words/phrases
- [ ] Tone appropriate for audience

### Conversion
- [ ] Single clear CTA
- [ ] Urgency or scarcity (if appropriate)
- [ ] Risk reversal (guarantee, trial)
- [ ] Social proof included
- [ ] Objections addressed

### Channel Optimization
- [ ] Format matches platform
- [ ] Length within limits
- [ ] Keywords/hashtags optimized
- [ ] Preview text optimized
- [ ] Mobile-friendly

## Output
Generate review report:
- Overall score (0-100)
- Pass/fail by category
- Critical issues (must fix)
- Recommendations (should fix)
- Suggestions (could improve)
- Approved with revisions / Approved / Rejected

## Example
```
/marketing:review landing-page-v1 --check all
/marketing:review email-sequence-v2 --check messaging,conversion
```

## Post-Workflow
Review report attached to asset. If approved, asset moves to distribute workflow. If revisions needed, asset returns to create workflow with feedback.
