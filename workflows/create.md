# Marketing Create Workflow

## Purpose
Generate marketing assets based on approved marketing briefs.

## Usage
```
/marketing:create <asset-type> --brief <brief-id>
```

## Supported Asset Types
- `landing-page` - Full landing page copy and structure
- `email-sequence` - Multi-email nurture or launch sequence
- `social-posts` - Platform-optimized social media content
- `ad-copy` - Paid advertising copy (Google, Meta, LinkedIn)
- `blog-post` - Long-form content with SEO optimization
- `video-script` - Script for promotional or educational video
- `sales-deck` - Presentation deck for sales enablement
- `case-study` - Customer success story format

## Workflow Steps

### 1. Brief Review
- Load marketing brief from knowledge base
- Extract key messaging, audience, and objectives
- Identify brand voice guidelines
- Check for existing templates or patterns

### 2. Asset Generation
- Apply appropriate template/pattern
- Generate multiple variations (A/B options)
- Ensure brand voice consistency
- Optimize for channel-specific requirements
- Include all necessary components (headlines, CTAs, social proof)

### 3. Quality Check
- Verify alignment with brief objectives
- Check messaging consistency
- Ensure clear call-to-actions
- Validate length/format constraints
- Review for brand voice adherence

### 4. Output
Generate complete asset package:
- Primary asset (ready to use)
- 2-3 variations for testing
- Component breakdown (headlines, body, CTAs)
- Channel-specific adaptations
- Asset brief summary

## Templates Available
- `templates/landing-page.md`
- `templates/email-sequence.md`
- `templates/social-posts.md`
- `templates/ad-copy.md`
- `templates/blog-post.md`
- `templates/video-script.md`
- `templates/sales-deck.md`
- `templates/case-study.md`

## Example
```
/marketing:create landing-page --brief feature-x-launch
/marketing:create email-sequence --brief onboarding-optimization
```

## Post-Workflow
Assets are saved to `knowledge-base/assets/` and queued for review workflow.
