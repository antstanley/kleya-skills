# Web baseline

Default design rules for web pages and web apps, from phones to large desktops. Use them to fill
topics the project hasn't settled. They are a starting point, not a canonical page: keep the rules
that apply, replace values the project has settled, leave out the rest, and never paste this file
into a spec. Pixel values are CSS pixels.

## How rules vary

Layout depends on width; control size depends on the pointer. Name conditions this way on the page:

| Condition | Meaning |
|---|---|
| A width, such as "below 1024 px" | The layout has less or more room |
| Touch (`pointer: coarse`) | A finger is the main input, whatever the width. Includes tablets on their side |
| Mouse (`pointer: fine`) | A mouse or trackpad is the main input |
| Compact | At least 1024 px wide **and** a mouse. Only for products that adopt a compact density |

These are the topics where values usually differ. Everything else below holds on every screen.

| Topic | Default | Where it differs |
|---|---|---|
| Body text | At least 16 px | 14 px in compact |
| Secondary text | At least 14 px | 12 px in compact |
| Form-field text | At least 16 px, because Safari on iPhone zooms in on smaller fields | Body size in compact |
| Control size | At least 44 × 44 px, with 8 px between neighbors | Smaller with a mouse if the project adopts it, such as 32 px high in compact; never below 24 × 24 px |
| Columns | One, in priority order | More from 768 px, where the content allows |
| Main navigation | A bar or sidebar from 1024 px | Below 1024 px, a menu icon, or a bottom bar with up to five destinations |
| Repeated key action | In place, near the top of the content | Below 1024 px, also in a bottom bar if it is needed throughout a long page |
| Hover | May add a shortcut with a mouse | Never the only way to reach anything |

## Principles

1. **Smallest screen first.** Decide how the main content and actions work there, then expand. Never shrink a finished desktop design.
2. **Same content everywhere.** Every screen size gets the same core content and actions at one URL, rearranged to fit.
3. **Fewer steps.** Flows work with one hand and divided attention.
4. **Familiar over novel.** Standard patterns, icons, and labels let people act without guessing.
5. **Speed is part of the design.** Every image, animation, and script has a cost, and it is highest on phones.

## Layout

Use one flexible layout. Build separate layouts for device classes only when they need different experiences and the extra upkeep is accepted. Never build a separate mobile site.

Breakpoints are the Tailwind CSS defaults, as minimum widths. Each adds to the layout below it.

| Breakpoint | Minimum width | Typical devices |
|---|---|---|
| (none) | 0 | Phones in portrait (design from 360 px) |
| `sm` | 640 px (40rem) | Large phones in landscape, small tablets |
| `md` | 768 px (48rem) | Tablets in portrait |
| `lg` | 1024 px (64rem) | Tablets in landscape, small laptops |
| `xl` | 1280 px (80rem) | Laptops and desktops |
| `2xl` | 1536 px (96rem) | Large desktops |

- The layout still works at 320 px. The narrowest phones, and a 1280 px desktop window zoomed to 400%, are that wide.
- If content breaks between two breakpoints, make the content flexible. Don't add breakpoints for particular devices.
- The page never scrolls sideways. Wide two-dimensional data, such as a comparison table, may scroll inside its own container.
- Stacked sections still read in a logical order, with essential information and the main action first.
- Long or secondary content collapses into expandable sections. It is never removed to save space.
- Space separates groups and prevents mis-taps. Products that adopt a compact density use alignment and dividers instead of extra space.
- Long pages have clear headings, short paragraphs, and a back-to-top control.

## Type and readability

- Use few type families, all legible at small sizes.
- Lines of body text run to about 45–75 characters, with a maximum width on text blocks.
- People can zoom and enlarge text without breaking the layout. Zoom is never disabled.
- Critical details, such as times, prices, addresses, and phone numbers, use the most readable style on the page.

## Navigation

- The menu is short, with predictable labels. Key pages are within two levels.
- Key actions stay visible outside a collapsed menu, and an opened menu is a simple list, not nested drop-downs.
- A slim sticky header keeps navigation in reach on long pages.
- The logo links to the home page. Deep structures have breadcrumbs. Large catalogues lead with search.

## Actions and touch

- Each view has one primary action, with an explicit label and a color that stands out.
- Everything that acts looks as if it can be pressed, including images, and responds at once with visible feedback.
- On phones, frequent actions sit in the lower half of the screen, within reach of a thumb.
- Controls stay clear of the screen edges, where system gestures interfere, and bottom bars keep them inside the safe area.
- Swipe, drag, and long press always have a visible alternative.
- Phone numbers are tap-to-call.

The 44 px target is project policy, not a WCAG AA requirement. Target Size (Minimum) (2.5.8, AA) asks for 24 × 24 px and Target Size (Enhanced) (2.5.5, AAA) for 44 × 44 px. Both have exceptions, including links inside a sentence. State the ones the project allows.

## Forms

- Ask only for what the task needs, in as few steps as possible.
- Fields are clearly labeled, use native pickers and the matching keyboard type, and allow paste and password managers.
- The on-screen keyboard never covers the focused field or its error.
- Rotating the device or losing the connection keeps what was entered.

## Motion and interruptions

- Avoid pop-ups and interstitials, including install prompts. Use inline messages or banners that don't block.
- Limit animation. Below 1024 px, use static images instead of parallax and heavy scroll effects.
- Content never jumps while the page loads or the user scrolls.

## Loading speed

- For at least 75% of visits, on phones and on desktops: Largest Contentful Paint within 2.5 seconds, Interaction to Next Paint within 200 ms, and Cumulative Layout Shift of 0.1 or less.
- Images are compressed and sized for the space they fill: WebP or AVIF for photos, SVG for icons.
- Images and video that start off-screen load lazily. The main image never does.
- Key content appears first on poor connections. Scripts and styles that aren't needed don't delay it.

## Accessibility

Target WCAG 2.2 Level AA unless the project has adopted another target, and follow
[accessibility.md](accessibility.md).

- Contrast is at least 4.5:1 for text and 3:1 for large text (24 px, or about 18.7 px bold). Icons, control borders, and focus indicators need 3:1 against what is next to them.
- Color is never the only signal.
- Every control has a name screen readers announce, meaningful images have alt text, and every action works by keyboard.

## Testing

- **While designing:** render at every breakpoint and at 320 px. Check wrapping, image cropping, and section order.
- **Before launch:** walk through key journeys on real phones and tablets, on several systems and browsers, and on a slow connection. Rotate the device, and test in the conditions of use, such as glare or motion. Emulation is not a real-device result.
- **After launch:** compare task success by device, and act when one lags behind.

## What changes the defaults

| Topic | Project facts to use instead |
|---|---|
| Layout | An adopted adaptive design, or a smallest design width. Keep the 320 px check |
| Breakpoints | The project's own names and values, including a component library's |
| Type and density | The adopted families, scale, and density |
| Navigation and actions | Site depth, existing header and menu components, and whether the surface sells something or supports a task. Leave out rules the product is too small to need |
| Control size | An existing rule or component-library minimum |
| Pop-ups | Legally required consent or age checks are recorded exceptions, not violations |
| Motion | The adopted motion policy |
| Loading speed | Existing budgets, image pipeline, and reporting |
| Testing | The supported devices and browsers, and tools verified to exist |

Record each departure from these defaults as a Decision, with its reason. Never present a default
as already implemented.
