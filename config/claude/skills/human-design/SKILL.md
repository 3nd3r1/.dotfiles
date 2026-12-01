---
name: human-design
description: Review or build a web page so it reads as designed by someone, not generated. Use when building, reviewing or polishing a landing page, marketing site, product page or any page a stranger will judge in two seconds, and whenever the user says a site looks AI-made, templated, generic or "like every other startup". Covers layout, type and image tells. For the words themselves, use human-writing.
---

# Human design

A stranger decides in two seconds whether someone cared.
Generated pages fail that by stacking defaults, each fine alone, that together read as a template.

Run this on every page before it ships.
Delete first. Most fixes are removals.

## Labels and scaffolding

No small caps label above a headline.
"FAQ" over "Questions." or "Pricing" over "Simple pricing." says the same thing twice and is the most common AI tell on the web.
If a section needs a label to make sense, the headline is wrong.

No tagline above the hero headline, least of all a three-part one ("Fast. Simple. Secure.").
The headline does that job.

No "Fig. 1", "01", "Step 2" numbering unless the reader needs the order.

No pill chips, badges or "New" tags as decoration.

## Type

Mono is for text a machine would print: prices, version and model numbers, code, specs.
Using it to look technical is a tell.

Links and buttons are sentence case in the body font.
Tracked mono caps with an arrow ("LEARN MORE →") is template.

One headline size per level, used the same way everywhere.

## Color

An accent color has one job, and the page says which.
Accent on markers, icons, dividers and labels at once means it has no job.

No gradient text, no glow, no purple to pink.

## Content blocks

No three-card grid of icon, title and line by default.
If the three points are real, a plain list often reads better.

No raw spec strings in marketing copy ("6x3 + 3 thumb per half").
Write one plain line a person would say. The full spec goes in a spec table.

No markers that need decoding ("Always", "Hold +" in an accent color before a title).
Put the meaning in the sentence.

## Images

Check what the visitor actually gets, not the source file.
Open the live image, save it, zoom in.

Image optimizers re-encode on request and soften fine texture, worst on dark product shots.
For hero and product renders, build every width once at your own quality and serve those files untouched.

Request about twice the frame width, so zooming and saving hold up.
Know the largest file size before you decide; a few hundred KB is fine.

An AI-generated source is often capped near 2048 px. Upscale it 2x before serving it wide on retina screens.

## Last check

Cover the labels, tags and markers with your hand.
If the page still makes sense, delete them.

Would the page look out of place next to a site known for its craft (Linear, Stripe, Apple)?
If yes, find the element that breaks it and remove it before adding anything.
