# Marketing Distribute Workflow

## Purpose
Optimize assets for specific channels and coordinate deployment.

## Usage
```
/marketing:distribute <asset-id> --channels <channel-list>
```

## Supported Channels

### Owned Channels
- `website` - Landing pages, blog, product pages
- `email` - Newsletters, sequences, transactional
- `blog` - Company blog, Medium, Substack
- `community` - Discord, Slack, forums
- `docs` - Documentation, README, help center

### Social Channels
- `twitter` - Posts, threads, polls
- `linkedin` - Posts, articles, newsletters
- `facebook` - Posts, stories, groups
- `instagram` - Posts, stories, reels
- `tiktok` - Short-form video
- `youtube` - Long-form video, shorts

### Paid Channels
- `google-ads` - Search, display, YouTube
- `meta-ads` - Facebook, Instagram
- `linkedin-ads` - Sponsored content, messages
- `twitter-ads` - Promoted tweets
- `reddit-ads` - Subreddit targeting
- `programmatic` - Display networks

### Partner Channels
- `pr` - Press releases, media outreach
- `influencer` - Creator partnerships
- `affiliate` - Partner promotions
- `integration` - Partner co-marketing

## Workflow Steps

### 1. Channel Analysis
- Review channel-specific requirements
- Check audience overlap with target
- Assess channel performance history
- Identify optimal posting times
- Review competitive presence

### 2. Asset Adaptation
- Resize/reformat for each channel
- Optimize copy length
- Adjust CTAs for platform
- Create platform-specific variations
- Generate required creatives (images, thumbnails)

### 3. Scheduling
- Determine optimal timing
- Sequence multi-channel rollout
- Account for time zones
- Plan for engagement monitoring
- Set up tracking URLs

### 4. Deployment
- Prepare publishing checklist
- Set up A/B tests if applicable
- Configure tracking and analytics
- Queue posts for publishing
- Enable monitoring alerts

## Channel Optimization Rules

### Twitter/X
- Max 280 characters (or thread)
- 2-3 hashtags max
- Visuals increase engagement 35%
- Best times: Tue-Thu 9am-11am

### LinkedIn
- Professional tone
- 1300 character max for posts
- Native video performs best
- Best times: Tue-Thu 8am-10am

### Email
- Subject line: 40-50 characters
- Preview text: 80-100 characters
- Mobile-first design
- Best times: Tue-Thu 10am-11am

### Landing Pages
- Load time < 3 seconds
- Above-fold CTA
- Mobile-responsive
- Social proof visible

## Output
Generate distribution plan:
- Channel-specific asset versions
- Publishing schedule
- Tracking setup (UTMs, pixels)
- Engagement monitoring plan
- Budget allocation (if paid)
- Success metrics by channel

## Example
```
/marketing:distribute feature-x-landing --channels website,email,linkedin,twitter
/marketing:distribute case-study --channels blog,linkedin,email,pr
```

## Post-Workflow
Deployment executed or queued. Assets and performance data feed into compound workflow.
