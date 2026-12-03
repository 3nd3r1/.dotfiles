---
name: web-launch
description: Pre-launch and discoverability checklist for web sites and landing pages. Use when setting up or auditing page metadata, OpenGraph/Twitter previews, favicons, robots.txt, sitemap.xml, llms.txt, served image quality, cookieless analytics, or doing a final pre-launch check before shipping a site.
---

# Web launch checklist

Verify metadata, crawlability, served assets, and live behavior before a site goes public. For visual polish use `human-design`. For copy use `human-writing`. For Coolify deployments use `coolify`.

## Metadata and previews

- Set `title` (with a per-page template), `description`, canonical URL, `application-name`, `theme-color`, and `format-detection` (`telephone=no`).
- Add OpenGraph (`type`, `site_name`, `locale`, `url`, `title`, `description`, `image`) and Twitter (`summary_large_image`) tags.
- Use an absolute URL for `og:image` (`1200x630` PNG) with `og:image:width`, `og:image:height`, and `og:image:alt`.
- Ship real icons: `favicon.ico` (16x16 and 32x32), `favicon-16x16.png`, `favicon-32x32.png`, and `apple-touch-icon.png` (180x180).
- Only add JSON-LD structured data for things that are true today. Never emit `Product` or `Offer` schema before something is actually for sale.

## Crawlers and AI discoverability

- Serve `/robots.txt`. Allow public pages and disallow `/api/` plus private, user-generated, or ephemeral routes (such as temporary snapshot links).
- If pre-launch indexing is gated behind a flag, verify `/robots.txt` and `<meta name="robots">` are switched open right before launch.
- Serve `/sitemap.xml` listing every public indexable route with canonical URLs.
- Add `/llms.txt` for developer tools or products meant to be read by AI agents.

## Served images and media

- Check the file the browser actually receives, not the source asset. Open the live image URL, save it, and inspect it at real size.
- Skip runtime image optimizers on hero and product renders. Prebuild static widths at roughly 2x frame width and serve them untouched.

## Analytics, email, and deploys

- Default to cookieless analytics (self-hosted Umami on Coolify) so no cookie banner is needed.
- Preserve and pass through UTM parameters on forms, CTAs, and checkout metadata when links come from events, QR codes, or campaigns.
- For transactional email or waitlists (Resend), verify domain DNS records (SPF, DKIM, DMARC) and note US data processing on the privacy page when applicable.
- For private repos deployed to Coolify, confirm deploy key and push webhook are wired.

## Live verification

Test against the live domain, not localhost:

1. Check HTTP 200 and expected body on `/`, `/robots.txt`, `/sitemap.xml`, and the `og:image` URL.
2. Inspect rendered desktop and mobile views for layout shift, clipped nav links, and broken images.
3. Run every form, waitlist, or payment CTA end to end and verify the side effect (email sent, DB row written, webhook received).
