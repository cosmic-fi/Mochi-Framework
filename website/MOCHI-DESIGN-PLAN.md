# Mochi --- Brand, Website & Documentation Design Plan

**Product:** Mochi, a UI framework for Roblox Studio\
**Website:** Marketing landing page and developer documentation portal\
**Design direction:** Cute, modern, premium, developer-focused\
**Suggested stack:** SvelteKit, JavaScript, vanilla CSS

## 1. Vision and positioning

Mochi should feel like a real developer product: approachable and
playful, but technically credible. Its website should quickly
communicate that Mochi helps Roblox developers build attractive,
consistent interfaces without repeatedly building common UI patterns
from scratch.

**Brand line:** Simple. Sweet. Powerful.

Brand traits: - Friendly and approachable - Modern and minimal - Playful
without looking childish - Lightweight in presentation - Customizable
and developer-oriented

The mascot should be recognizable, but should not dominate technical
content or make the product feel like a toy.

## 2. Visual identity

### Core palette

  Token        Hex         Intended use
  ------------ ----------- ------------------------------
  Strawberry   `#FF8CA8`   Primary brand accent
  Sakura       `#FFB3C6`   Secondary accent
  Blush        `#FFE6ED`   Soft surfaces and highlights
  Cream        `#FFF9F8`   Light theme background
  Charcoal     `#2A2A2F`   Dark surfaces and text
  Slate        `#6B6B73`   Secondary text

### Light theme

-   Background: `#FFF9F8`
-   Surface: `#FFFFFF`
-   Secondary surface: `#FFF1F4`
-   Primary text: `#242429`
-   Secondary text: `#77747B`
-   Border: `#F0E3E7`
-   Accent: `#F47798`
-   Accent hover: `#E96789`

### Dark theme

-   Background: `#19191E`
-   Surface: `#222229`
-   Elevated surface: `#2B2B34`
-   Primary text: `#F7F3F4`
-   Secondary text: `#AAA4AD`
-   Border: `#393640`
-   Accent: `#FF91AD`
-   Accent hover: `#FFABC0`

Do not implement dark mode as a simple color inversion. Tune contrast,
elevation, borders, and muted surfaces independently for each theme.

### Typography

Recommended: - Headings: Nunito - Body: Inter - Code: JetBrains Mono

Use expressive, large hero typography; readable body sizes; comfortable
line heights; clear heading hierarchy; and monospace typography for
code.

### Shape and visual language

Use rounded corners, subtle borders, restrained shadows, soft gradients,
small sparkles, pill labels, and carefully controlled transitions.

Avoid excessive glassmorphism, oversized shadows, random decorative
elements, continuous motion, and generic SaaS template styling.

### Design tokens

Create centralized CSS variables for: - Brand and semantic colors -
Light and dark surfaces - Typography families and scales - Spacing -
Border radii - Shadows - Focus rings - Transition durations - Content
widths and layout breakpoints

Example starting tokens:

``` css
:root {
  --color-brand: #FF8CA8;
  --color-brand-soft: #FFB3C6;

  --radius-sm: 8px;
  --radius-md: 14px;
  --radius-lg: 20px;
  --radius-xl: 28px;

  --shadow-card: 0 8px 30px rgba(42, 42, 47, 0.06);

  --transition-fast: 160ms ease;
  --transition-normal: 240ms ease;

  --font-heading: 'Nunito', sans-serif;
  --font-body: 'Inter', sans-serif;
  --font-code: 'JetBrains Mono', monospace;
}
```

Treat these as initial values, not immutable design constraints.
Validate contrast and visual balance in the browser.

## 3. Product website structure

The website contains two connected experiences:

1.  A marketing landing page.
2.  A dedicated Markdown-powered documentation portal.

Both share the same design tokens, logo, theme system, typography, and
interaction language. The documentation should feel like a focused
developer tool rather than a blog.

## 4. Landing page

### Navigation

Create a compact sticky navigation bar.

Left: - Mochi logo and mascot mark.

Center: - Home - Features - Components - Documentation

Right: - Theme toggle - GitHub link - Get Started CTA

Include a responsive mobile menu, active states, smooth anchor
navigation, and a subtle background/border treatment on scroll. Do not
let the navigation consume excessive vertical space.

### Hero

Suggested copy:

**Eyebrow:** A UI framework for Roblox Studio

**Heading:** Build beautiful interfaces. The sweet way.

**Description:** Mochi makes creating modern, customizable and
consistent Roblox interfaces easier. Spend less time building UI from
scratch and more time bringing your ideas to life.

**Primary CTA:** Get Started\
**Secondary CTA:** Explore Documentation

Show small supporting attributes such as Lightweight, Customizable, and
Developer-friendly only if they accurately describe the product.

Use a two-column desktop composition: - Left: eyebrow, large heading,
supporting copy, CTAs, short supporting highlights. - Right: a
convincing interface showcase that resembles a real Roblox game UI built
with Mochi.

The showcase should demonstrate that Mochi is a UI framework, not merely
a cute brand. Avoid generic stock illustrations.

### Component showcase

Show realistic examples of: - Buttons - Toggles - Checkboxes -
Dropdowns - Input fields - Notifications - Cards - Windows - Sliders -
Tabs

Use actual reusable Svelte components where practical. Add meaningful
interactions to selected examples: toggle state, dropdown selection,
button feedback, and theme switching. Do not imply that website
components are the Roblox runtime implementation.

### Features

Use a balanced grid with concise descriptions:

-   **Beautiful by Default:** polished interfaces without styling every
    element from scratch.
-   **Fully Customizable:** adapt colors, sizes, spacing, and component
    appearance.
-   **Consistent Components:** maintain a consistent design language
    across a game.
-   **Developer Friendly:** simple APIs and predictable component
    behavior.
-   **Lightweight:** keep the workflow efficient.
-   **Extensible:** adapt the framework to project requirements.

Do not invent benchmarks, compatibility claims, or technical
capabilities that have not been verified.

### Code preview

Create an editor-style panel with syntax highlighting, a file label,
copy button, and a short explanation.

Illustrative placeholder only:

``` lua
local Mochi = require(path.To.Mochi)

local window = Mochi:CreateWindow({
    Title = "My Game",
    Theme = "Dark"
})

window:AddButton({
    Name = "Click Me",
    Callback = function()
        print("Hello, Mochi!")
    end
})
```

This is not a verified Mochi API. Replace it with tested examples from
the actual framework before publishing.

### Getting started

Show a short installation journey: 1. Obtain Mochi. 2. Add it to Roblox
Studio. 3. Require the framework. 4. Create a first interface.

Use the real project installation instructions. Link to the
corresponding documentation article.

### Final CTA and footer

Suggested CTA:

**Ready to make something sweet?**\
Start building better interfaces with Mochi.

Buttons: Get Started and Explore GitHub.

Footer: - Logo and short description - Documentation links - GitHub -
Community link, if available - Copyright

Keep the footer compact and polished.

## 5. Documentation portal design

### Overall layout

On wide screens, use a three-column layout:

-   Left: documentation sidebar
-   Center: article content
-   Right: table of contents

Suggested proportions: - Sidebar: 240--280px - Article: maximum width
around 800px - TOC: 180--220px

On narrower screens, hide the right TOC and convert the sidebar into a
mobile drawer.

### Header

Include: - Mochi logo - Documentation label - Search trigger - Theme
toggle - GitHub link - Mobile sidebar control

### Sidebar

Generate navigation from discovered Markdown files and metadata. Support
nested folders, expandable categories, active article highlighting,
ordering, hidden pages, and a scrollable region.

Example structure:

``` text
Getting Started
  Introduction
  Installation
  Quick Start

Components
  Buttons
  Windows
  Notifications
  Inputs
  Sliders

Guides
  Themes
  Customization
  Advanced Usage
```

Category names and ordering should be configurable rather than
permanently tied to folder names.

### Article content

Prioritize comfortable reading. Support: - H1 through H6 - Paragraphs -
Bold and italic text - Ordered and unordered lists - Nested lists -
Tables - Blockquotes - Horizontal rules - Inline code - Fenced code
blocks - Images - Links - Task lists - Safe, sanitized HTML where
enabled

Use consistent spacing, readable line length, clear heading hierarchy,
and well-designed link and focus states.

### Code blocks

Use Shiki or another maintained syntax highlighter. Include: - Language
label - Copy button and copied feedback - Horizontal scrolling -
Long-line support - Accessible contrast - Consistent editor styling

Do not write a custom syntax highlighter.

### Table of contents

Build it from article headings. Generate stable heading IDs, support
nested hierarchy, highlight the current section, and scroll to headings
when clicked. Hide the TOC when there are too few headings.

Use IntersectionObserver through an appropriate Svelte action or
component implementation.

### Article navigation

At the bottom of each article, show Previous and Next links based on
generated navigation order. Do not hardcode these links in individual
article components.

## 6. Markdown-first documentation system

This is a core architectural requirement: adding a Markdown file should
be enough to create a documentation page. No new Svelte page component
or manual route registration should be needed.

### Suggested content structure

``` text
src/content/docs/
├── introduction.md
├── installation.md
├── getting-started.md
├── components/
│   ├── buttons.md
│   ├── windows.md
│   ├── notifications.md
│   └── inputs.md
└── guides/
    ├── theming.md
    └── customization.md
```

### Frontmatter

Support optional YAML frontmatter:

``` md
---
title: Buttons
description: Learn how to create and customize buttons.
category: Components
order: 1
icon: mouse-pointer
---

# Buttons

Buttons are one of the fundamental components available in Mochi.

## Basic Usage

Write documentation here.
```

Suggested fields:

  Field           Purpose
  --------------- ------------------------------
  `title`         Article title
  `description`   Short summary
  `category`      Navigation category
  `order`         Sort order
  `icon`          Optional navigation icon
  `hidden`        Exclude from navigation
  `draft`         Exclude unpublished articles

Metadata should be optional where reasonable. Derive a title from the
filename if one is not supplied.

### Discovery and routing

Use Vite's `import.meta.glob` to discover Markdown files at build time.
Verify the exact SvelteKit/Vite configuration and generated paths.

Use a catch-all route such as:

``` text
src/routes/docs/[...slug]/+page.js
```

Example URLs:

``` text
/docs/introduction
/docs/installation
/docs/getting-started
/docs/components/buttons
/docs/components/windows
/docs/guides/theming
```

The loader should: 1. Receive the requested slug. 2. Normalize it. 3.
Match it against the discovered document registry. 4. Parse frontmatter.
5. Process the Markdown. 6. Return the content and metadata. 7. Return a
proper 404 for missing pages.

Prevent path traversal and do not allow arbitrary filesystem paths.

### Markdown processing

A possible processing stack: - `gray-matter` for frontmatter - `unified`
for the processing pipeline - `remark-parse` for Markdown - `remark-gfm`
for GitHub Flavored Markdown - `remark-rehype` for conversion -
`rehype-slug` for heading IDs - `rehype-autolink-headings` for heading
links - `rehype-sanitize` for HTML sanitization - Shiki for code
highlighting

Choose one coherent pipeline. Avoid overlapping processors and verify
package compatibility.

Do not enable unrestricted raw HTML without a sanitization strategy.
Treat Markdown as content, not trusted executable code.

### Navigation generation

Create one navigation builder that: - Groups documents into categories -
Sorts categories and articles - Generates canonical URLs - Supports
nested folders - Filters hidden and draft documents - Handles missing
optional metadata

### Images and assets

Support Markdown images such as:

``` md
![Button example](./images/button-example.png)
```

Define a clear asset strategy. Raw Markdown imports do not automatically
guarantee that relative image paths resolve. Use either static public
assets with predictable URLs or a content asset directory with an
explicit URL mapping.

### Search

Build a client-side documentation index covering: - Article titles -
Descriptions - Headings - Article text

Use MiniSearch or a similarly lightweight library.

Requirements: - Ctrl+K / Cmd+K shortcut - Search dialog - Instant
filtering - Highlighted matches - Keyboard navigation - Enter to open -
Escape to close - Helpful empty state

Keep the index reasonably small. Do not introduce a hosted search
backend unless needed.

### Authoring workflow

The desired workflow is:

1.  Create a `.md` file under `src/content/docs`.
2.  Add optional frontmatter.
3.  Write Markdown.
4.  Save the file.
5.  The documentation system discovers it and makes it available.

Document this workflow in the repository README.

## 7. Interactions and motion

Use restrained motion to make the site feel responsive: - Smooth anchor
navigation - Button hover and pressed states - Soft card hover effects -
Theme transitions - Search dialog animation - Sidebar expand/collapse -
Copy feedback - Subtle hero entrance - Active heading updates

Prefer CSS transitions. Most transitions should be around 150--300ms.
Avoid excessive parallax and continuous decorative motion. Respect
`prefers-reduced-motion`.

## 8. Responsive behavior

Test at: - Desktop: 1440px and above - Laptop: 1024--1439px - Tablet:
768--1023px - Mobile: 320--767px

Landing page: - Two-column hero on desktop - Single-column hero on
mobile - Responsive feature grid - Showcase that remains usable on small
screens

Documentation: - Three columns on wide screens - Hide right TOC on
narrower screens - Sidebar becomes a mobile drawer - Article uses
available width - Code blocks scroll horizontally - Tables remain usable
on mobile

Prevent horizontal page overflow.

## 9. Accessibility

Implement: - Semantic HTML - Keyboard-accessible navigation - Visible
focus indicators - Accessible labels - Logical heading hierarchy -
Sufficient contrast - Accessible dialogs and dropdowns - Reduced-motion
support - Screen-reader-friendly status messages - Appropriate ARIA
attributes

Do not rely only on color to communicate active, success, or error
states.

## 10. Performance and SEO

Requirements: - Avoid unnecessary dependencies - Lazy-load nonessential
images - Optimize images - Minimize layout shifts - Avoid large
animation libraries - Keep the search index small - Generate metadata
per article - Add Open Graph metadata - Add favicon and site manifest -
Generate a sitemap - Provide useful 404 pages

Prefer prerendering for static content where appropriate. Verify that
catch-all documentation routes work with the selected deployment adapter
and output mode.

## 11. Recommended project structure

``` text
mochi-website/
├── static/
│   ├── images/
│   ├── logo/
│   └── favicon/
├── src/
│   ├── lib/
│   │   ├── components/
│   │   ├── landing/
│   │   ├── docs/
│   │   ├── docs-engine/
│   │   └── styles/
│   ├── content/
│   │   └── docs/
│   └── routes/
│       ├── +layout.svelte
│       ├── +page.svelte
│       └── docs/
│           ├── +layout.svelte
│           ├── +page.svelte
│           └── [...slug]/
│               └── +page.js
├── package.json
└── svelte.config.js
```

This is a recommended starting point. Refine it when necessary, while
keeping the marketing site, documentation engine, and shared components
separate.

## 12. Suggested dependencies

Evaluate and install only what is needed:

  Package                      Purpose
  ---------------------------- -----------------------
  SvelteKit                    Application framework
  `gray-matter`                Frontmatter
  `unified`                    Content pipeline
  `remark-parse`               Markdown parser
  `remark-gfm`                 Extended Markdown
  `remark-rehype`              Markdown-to-HAST
  `rehype-slug`                Heading IDs
  `rehype-autolink-headings`   Heading links
  `rehype-sanitize`            HTML sanitization
  `shiki`                      Syntax highlighting
  `minisearch`                 Documentation search
  `lucide-svelte`              Icons

The final combination may differ if a simpler, reliable approach is
available. Check compatibility before installing.

## 13. Quality expectations

Do not settle for: - A generic navbar and hero - Plain cards arranged in
a grid - Default browser styling - Unstyled Markdown output - A basic
text-only sidebar - Placeholder content everywhere - Static screenshots
presented as interactive components

Pay particular attention to visual hierarchy, whitespace, typography,
alignment, consistency, details, and responsive behavior.

The landing page should be visually impressive. The documentation should
be exceptionally comfortable to read and navigate.

## 14. Definition of done

-   [ ] Landing page is fully implemented
-   [ ] Documentation portal is fully implemented
-   [ ] Both share a consistent brand identity
-   [ ] Light and dark themes work
-   [ ] Theme selection persists
-   [ ] Markdown files are automatically discovered
-   [ ] New Markdown files become accessible without new Svelte pages
-   [ ] Frontmatter is supported
-   [ ] Nested documentation paths work
-   [ ] Sidebar navigation is generated automatically
-   [ ] Markdown tables and lists render correctly
-   [ ] Code highlighting works
-   [ ] Copy buttons work
-   [ ] Table of contents is automatic
-   [ ] Search indexes all documentation
-   [ ] Previous and next navigation works
-   [ ] Mobile layouts work
-   [ ] Important interactions are functional
-   [ ] Accessibility has been reviewed
-   [ ] No major console errors
-   [ ] Production build succeeds

## 15. Final creative direction

Make Mochi feel like a product developers genuinely want to use.

The brand should be cute, but the website should be sophisticated. The
landing page should make people interested in trying Mochi. The
documentation should make people comfortable learning and using it. The
architecture should make maintaining and expanding the website
straightforward.

Do not sacrifice usability for aesthetics, or aesthetics for simplicity.

**Mochi --- Simple. Sweet. Powerful.**
