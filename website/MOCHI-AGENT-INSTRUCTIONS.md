# Mochi Website --- Agent Implementation Instructions

You are the lead frontend engineer and product designer responsible for
implementing the Mochi website from the accompanying design plan.

Your job is to build the actual working product, not merely produce
mockups or a static visual concept.

## 1. Mission

Build a polished website for Mochi, a Roblox Studio UI framework. The
site has two primary areas:

1.  A distinctive marketing landing page.
2.  A complete developer documentation portal powered by Markdown files.

The website must be visually cohesive, responsive, accessible,
maintainable, and production-buildable.

Read the full `MOCHI-DESIGN-PLAN.md` before starting. Treat it as the
product and design specification. If this file is supplied
independently, request or locate the design plan before making major
design decisions.

## 2. Non-negotiable technical constraints

-   Use SvelteKit.
-   Use JavaScript, not TypeScript.
-   Use vanilla CSS; do not add Tailwind.
-   Build reusable Svelte components.
-   Keep design tokens centralized.
-   Keep Markdown discovery, parsing, navigation, and search logic
    separate from presentation components.
-   Avoid unnecessary dependencies.
-   Do not invent Mochi framework APIs, installation steps,
    compatibility claims, or performance benchmarks.
-   Do not leave dead buttons, fake links, or decorative controls that
    appear interactive but do nothing.

If an existing repository is supplied, inspect it first. Preserve useful
existing code and conventions instead of replacing the project
unnecessarily.

## 3. Work process

### Step 1 --- Inspect and plan

Before editing: 1. Inspect the repository structure. 2. Read
`package.json`, SvelteKit configuration, and existing routes. 3.
Identify existing assets, logo files, and brand resources. 4. Identify
any existing Mochi framework documentation or verified API examples. 5.
Check the installed SvelteKit and Vite versions. 6. Write a short
implementation checklist based on the design plan.

Do not assume the repository is empty.

### Step 2 --- Establish the design foundation

Implement: - CSS reset and global styles - Color and semantic theme
tokens - Typography - Spacing and radius tokens - Shared buttons,
badges, cards, and icon treatments - Theme switching - Persistent theme
preference - Responsive breakpoints - Focus and reduced-motion styles

Test both light and dark themes before building the full site.

### Step 3 --- Build the marketing website

Implement the landing page in reusable sections: - Navigation - Hero -
UI component showcase - Features - Code preview - Getting started -
Final CTA - Footer

Use real, reusable UI examples where practical. The showcase should look
like a believable Roblox game interface and communicate the framework's
purpose immediately.

Use placeholder code only when clearly marked as illustrative. Replace
it with verified Mochi API examples if the actual framework source or
documentation is available.

### Step 4 --- Build the Markdown engine

This is a core deliverable. Do not postpone it until the very end.

Implement a content registry that discovers `.md` files at build time.
Use a Vite-compatible glob strategy and verify its behavior under the
installed SvelteKit version.

The system must: - Discover nested Markdown files. - Parse optional YAML
frontmatter. - Derive a title from the filename if missing. - Generate
canonical slugs and URLs. - Generate navigation from discovered
documents. - Support category and article ordering. - Exclude hidden and
draft content from public navigation. - Load an article by its URL
slug. - Return a proper 404 for unknown slugs. - Avoid unsafe filesystem
path resolution. - Support Markdown images through a documented asset
strategy.

Use a catch-all route such as `/docs/[...slug]`. Do not create a
separate Svelte page for each article.

Do not assume a raw Markdown import automatically resolves relative
images. Test the chosen strategy.

### Step 5 --- Build the documentation UI

Implement: - Documentation header - Search trigger and dialog -
Responsive sidebar - Article renderer - Code blocks with syntax
highlighting - Copy buttons - Automatically generated table of
contents - Active heading tracking - Previous/next article navigation -
Mobile sidebar drawer - Empty, loading, and not-found states

Keep article content readable and focused. The documentation interface
should feel like a premium developer tool.

### Step 6 --- Implement search

Build a client-side search index from document metadata and processed
text.

Search: - Titles - Descriptions - Headings - Article body

Support: - Ctrl+K / Cmd+K - Keyboard navigation - Enter to open a
result - Escape to close - Highlighted query matches - Empty and
no-results states

Keep search results synchronized with the generated document registry.
Do not maintain a second manually curated list of pages.

### Step 7 --- Polish and verify

Review: - Layout and typography - Spacing and alignment - Hover and
focus states - Mobile navigation - Theme persistence - Markdown
rendering - Search behavior - Code copy feedback - Browser console -
Production build

Fix problems rather than documenting them as known issues.

## 4. Markdown authoring contract

The intended authoring workflow must remain simple:

1.  Add a Markdown file under `src/content/docs/`.
2.  Optionally add frontmatter.
3.  Write standard Markdown.
4.  Save the file.
5.  The site discovers the page and includes it in routing and
    navigation.

Example:

``` md
---
title: Buttons
description: Learn how to create and customize buttons.
category: Components
order: 1
---

# Buttons

Article content goes here.

## Basic Usage

More content goes here.
```

A missing `title` should fall back to a readable filename-derived title.
Optional metadata must not cause the entire documentation build to fail.

Use a safe Markdown processing pipeline. Sanitize HTML if raw HTML is
supported. Never execute scripts or arbitrary code embedded in
documentation.

## 5. Visual quality bar

Do not produce a generic template.

The site should have: - A recognizable Mochi identity - Deliberate
typography - Strong visual hierarchy - Carefully tuned light and dark
themes - A convincing framework showcase - Refined hover, focus, and
active states - Consistent radii, borders, and spacing - Thoughtful
empty and error states - Responsive layouts that feel designed, not
merely compressed

Use the brand mascot as a supporting element in appropriate places such
as the hero, empty search state, and 404 page. Do not overuse it.

Avoid: - Excessive gradients - Excessive glass effects - Constant
animations - Generic stock illustrations - Unverified product claims -
Placeholder API examples presented as real - Unnecessary dependencies

## 6. Functional quality bar

Every visible interactive element must work.

Examples: - Navigation links navigate to valid destinations. - Theme
toggle changes the whole site and persists the selection. - Search
opens, filters, navigates, and closes correctly. - Sidebar categories
expand and collapse. - Active article is highlighted. - TOC links scroll
to the correct headings. - Copy buttons copy the correct code and show
feedback. - Previous/next links follow generated article order. - Mobile
menu opens and closes accessibly. - External links use valid
destinations.

If a destination is unknown, do not fabricate it. Use a clearly
identified placeholder only during development and remove or disable it
before release.

## 7. Responsive and accessibility requirements

Test at 1440px, 1024px, 768px, and 320px widths.

Ensure: - No horizontal page overflow. - Mobile navigation is usable. -
Code blocks scroll horizontally when necessary. - Tables remain
readable. - Focus indicators are visible. - Controls have accessible
names. - Dialogs and menus support keyboard interaction. - Headings are
semantically ordered. - Contrast is sufficient. - Reduced-motion
preferences are respected.

## 8. Testing checklist

Before declaring completion, verify:

### Landing page

-   [ ] All sections render
-   [ ] Navigation works
-   [ ] CTAs have valid destinations
-   [ ] Showcase interactions work
-   [ ] Code copy works
-   [ ] Light and dark themes work
-   [ ] Mobile layout works

### Documentation engine

-   [ ] Root-level Markdown file loads
-   [ ] Nested Markdown file loads
-   [ ] New Markdown file is discovered without a new route component
-   [ ] Missing frontmatter works
-   [ ] Missing article returns 404
-   [ ] Hidden and draft rules work
-   [ ] Navigation grouping and sorting work
-   [ ] Relative images resolve according to the documented strategy
-   [ ] Markdown tables, lists, links, and blockquotes render
-   [ ] Code highlighting works
-   [ ] HTML sanitization is effective if raw HTML is enabled

### Documentation UI

-   [ ] Sidebar active state works
-   [ ] Sidebar mobile drawer works
-   [ ] Search indexes all published documents
-   [ ] Keyboard search shortcut works
-   [ ] TOC is generated from headings
-   [ ] Active heading tracking works
-   [ ] Previous/next links work
-   [ ] Copy buttons work
-   [ ] Theme persists

### Release quality

-   [ ] No major console errors
-   [ ] No broken internal links
-   [ ] No dead interactive controls
-   [ ] Responsive behavior verified
-   [ ] Accessibility reviewed
-   [ ] Production build succeeds
-   [ ] Deployment mode supports the chosen routing and prerendering
    strategy

## 9. How to report progress

Work in small, verifiable phases. After each phase: 1. State what was
implemented. 2. List the important files created or changed. 3. State
what was tested. 4. Identify any remaining blockers. 5. Continue to the
next phase unless user input is required.

Do not stop after creating a plan or a visual mockup. Implement the
working website.

Do not claim a feature is complete until it has been tested.

## 10. Final handoff

At completion, provide: - Summary of the implemented website - Final
project structure - Setup and development commands - Build and
deployment instructions - Markdown authoring instructions - List of
verified functionality - Any remaining limitations or decisions
requiring the project owner's input

The result should be a cohesive, polished Mochi website that developers
enjoy exploring and whose documentation can grow simply by adding
Markdown files.

**Mochi --- Simple. Sweet. Powerful.**
