# Mobile design baseline

Generic rules for web pages and web apps used on phones and tablets. This is a starting
point, not a canonical page: use [tailoring.md](tailoring.md) to keep, adapt, or omit each
rule. Pixel values are CSS pixels.

Design for people who are on the move, multitasking, on a weak connection or in bright
light, often holding the phone in one hand, and who skim rather than read.

## Principles

1. **Mobile first.** Decide how the most important content and actions work on the smallest screen, then expand the layout for larger ones. Never shrink a finished desktop design.
2. **Same core, adapted form.** Mobile offers the same core content and actions as desktop, rearranged for a small screen.
3. **Touch, not cursor.** Every interactive element is comfortable to use with a finger, and nothing depends on hover.
4. **Fewer steps.** Each tap moves the user toward their goal. Flows work one-handed and with divided attention.
5. **Familiar over novel.** Standard patterns, icons and labels let users act without guessing.
6. **Speed is part of the design.** Every image, animation and script has a cost, and that cost is highest on mobile.
7. **Accessible from the start.** Build accessibility in early rather than retrofitting it.

## Layout

**Responsive by default.** Use one flexible layout, at one URL, that adapts to any screen width. Design fluidly from the smallest phone upward and check the widths in between. Use an adaptive design, with separate layouts for particular device classes, only when devices genuinely need different experiences (for example, a search-first catalogue on phones and a full collection on laptops) and the extra maintenance is accepted. Do not build a separate mobile site on its own subdomain.

**Breakpoints.** Use the Tailwind CSS default breakpoints. They are minimum widths: styles with no breakpoint apply to every width, and each breakpoint adds to them as the screen grows.

| Breakpoint | Minimum width   | Typical devices                          |
| ---------- | --------------- | ---------------------------------------- |
| (none)     | 0               | Phones in portrait (design from 360 px)  |
| `sm`       | 640 px (40rem)  | Large phones in landscape, small tablets |
| `md`       | 768 px (48rem)  | Tablets in portrait                      |
| `lg`       | 1024 px (64rem) | Tablets in landscape, small laptops      |
| `xl`       | 1280 px (80rem) | Laptops and desktops                     |
| `2xl`      | 1536 px (96rem) | Large desktops                           |

Write the base layout for a 360 px screen first, then add changes at larger breakpoints. The base layout must still work down to 320 px: the narrowest phones and a 1280 px desktop window zoomed to 400% reach that width, and WCAG 2.2 Reflow (1.4.10, Level AA) is tested there. Do not invent extra breakpoints for particular devices. If content breaks between two breakpoints, fix the content's flexibility rather than adding a breakpoint.

**On phones, a single column in priority order.**

- Elements that sit side by side on desktop, such as a headline, image and call to action, stack vertically so users can scroll and tap without zooming or panning sideways.
- Essential information and the main action come first. Check that each sequence of sections and each user journey still reads logically once stacked.
- Collapse dense or secondary content, such as specification sheets, FAQs and long details, into accordions or other expandable sections instead of deleting it.
- Shorten, split or partly collapse a section that feels long once stacked.
- The page itself never scrolls sideways at any width. Wide data with two dimensions, such as a comparison table, may scroll horizontally inside its own container.
- Full-bleed images are fine if they scale without cropping important detail.

**Whitespace and hierarchy.**

- Leave generous space around text and between elements. It aids reading, prevents mis-taps and makes buttons and key sections stand out.
- Make text-heavy pages manageable with clear headings, short scannable paragraphs and alternating section backgrounds between long runs of content.
- Test the hierarchy early. Users should find what they need without endless scrolling or guessing where to tap.
- On long pages, offer a back-to-top control.

## Content

- Write concise, scannable copy. Lead with the key information. Keep paragraphs short.
- Keep every essential element on mobile: calls to action, key links, contact details, important media and page metadata. To save space, tighten copy and stack or collapse sections. Remove only optional content that does not change the page's message or value.
- Keep one visual language across all screen sizes: the same fonts, colours, imagery and tone.
- Make the information mobile users often come for easy to find, such as contact details, opening hours, location and services.
- Illustrations and decorative images can break up text, but they must not push essential content down or slow the page.

## Typography and readability

- Use clean, simple, web-optimised typefaces, and few families. Every family must be legible on small screens and consistent with the site's style. Inter, Roboto and Montserrat are examples, not requirements.
- Body text and form-field text are at least 16 px (1rem). Smaller body text is hard to read on a phone, and Safari on iPhone zooms in when a user focuses a field with smaller text. Leave generous spacing between lines and blocks.
- Keep lines of body text to about 45–75 characters. Set a maximum width on text blocks so lines do not run across a wide tablet or desktop screen.
- Users can zoom and enlarge text without breaking the layout. Never disable zoom.
- Use strong colour contrast so text stays readable outdoors, in glare and in varied lighting. The minimum ratios are under Accessibility.
- Set critical details, such as phone numbers, addresses and hours, in the most readable style on the page.

## Navigation

- Keep the menu short and focused on the most important pages, with short, predictable labels.
- The main menu may collapse behind a familiar menu (hamburger) icon. The page's key actions, such as Shop, Contact, Book or Get a quote, stay visible outside it.
- Keep key pages within two levels of navigation.
- Avoid complex multi-level drop-down menus. An opened menu shows a simple list of large, tappable items.
- Use a slim sticky or fixed header at the top to keep navigation within reach on long pages without crowding the content.
- Make search prominent in the header when it helps people explore faster. Large catalogues may lead with search on mobile.
- Link the logo to the home page.
- Use breadcrumbs in deep structures so users know where they are and can step back.
- Use familiar icons for standard actions.

## Calls to action

- Give each view one clear primary call to action with an explicit label, in a colour that stands out from the surrounding scheme.
- Put it near the top of the content so the next step is visible without scrolling or searching.
- If an action is needed throughout a long page, such as buy, preorder, contact or chat, also anchor it in a persistent bar within thumb reach, usually at the bottom of the screen.
- Never remove a call to action to save space. Make sure buttons still stand out while the user scrolls.
- Make phone numbers tap-to-call.

## Touch interaction

- Tap targets are at least 44 × 44 px and usable without zooming. This applies to buttons, links, icons, form controls and images that act as buttons, which must also look tappable. The size is project policy, not a Level AA requirement: WCAG 2.2 Target Size (Minimum) (2.5.8, AA) requires 24 × 24 px, and Target Size (Enhanced) (2.5.5, AAA) requires 44 × 44 px. Both have exceptions, including links inside a sentence; state which exceptions the project's rule allows.
- Leave enough space between targets, especially in lists and forms, so users do not hit the wrong one.
- Put frequent and essential actions where a thumb reaches them in one-handed use, generally the lower half of the screen.
- Keep important controls clear of the screen edges, where system swipe gestures interfere. In a bar anchored to the bottom, keep the controls themselves inside the safe area.
- Anything revealed on hover must also be reachable by tap.
- Interactive elements respond instantly and as expected to taps and gestures, with visible feedback such as a colour change or a subtle animation.

## Forms

- Keep forms short: ask only for what the task needs, in as few steps as possible.
- Use large, clearly labelled fields with generous spacing between them.
- Test every form by tapping, scrolling and rotating the device.

## Interruptions and motion

- Avoid pop-ups and interstitials. Use in-line messages or non-blocking banners instead.
- Limit animation. On mobile, replace parallax and heavy scroll effects with static images.
- Prevent layout shift. Content must not jump while the page loads or the user scrolls.

## Performance

- Load targets, for at least 75% of mobile visits: Largest Contentful Paint within 2.5 seconds, Interaction to Next Paint within 200 ms, and Cumulative Layout Shift of 0.1 or less.
- Compress images without visible quality loss, and size them for the space they fill. Prefer modern formats such as WebP or AVIF for raster images. Where those cannot be used, use JPEG for photos and PNG only for graphics that need transparency or exact reproduction. Use SVG for icons and other simple vector graphics.
- Lazy-load images and video that start off-screen, and never the main image visible on load.
- Remove unnecessary JavaScript and CSS that delays rendering.
- Cache static assets and serve them from a content delivery network close to users.
- Load progressively so key content appears first on poor connections.
- Track those three metrics, the Core Web Vitals, which cover loading speed, responsiveness to input and visual stability.

## Accessibility

Target WCAG 2.2 Level AA, unless the project's design guidelines adopt a different target.

- Contrast is at least 4.5:1 for normal text and 3:1 for large text (24 px, or about 18.7 px bold). Icons, control borders, focus indicators and other visual cues that users need to identify a control also need at least 3:1 against what is next to them.
- Do not rely on colour alone. Pair colour with icons, shapes or text.
- Give every meaningful image alt text.
- Label every control in a way screen readers can announce.
- Support keyboard and voice navigation, because not everyone uses touch.
- Text scaling is covered under Typography and readability, and target size under Touch interaction.

## Search visibility

- Google indexes and ranks the mobile version of a page. Give it the same core text, headings, images, links, media, metadata and structured data as desktop. Collapsed content counts; missing content does not.
- Serve one URL for every device, and let the layout adapt.
- Google's ranking systems also use Core Web Vitals and other page-experience signals, so the performance rules above support search visibility.

## Testing

**While designing.**

- Preview every page at every breakpoint. Check that text wraps cleanly with enough space around it, images scale without losing important detail, and sections stack in a logical order.
- Use browser device emulation and clickable prototypes at phone sizes for quick checks, including emulated touch.

**Before launch.**

- Test on real devices across several screen sizes, operating systems and browsers, not only your own phone.
- Walk through each key journey as a typical visitor would. Look for sections that feel too long, buttons that are easy to miss while scrolling, and anything that breaks when the device is rotated.
- Test on throttled or real slow mobile networks (4G, and also 3G).
- Check readability and interaction outdoors, in glare and in motion.
- Check that touch targets and gestures respond accurately and instantly.
- Measure load speed, input responsiveness and unexpected layout shifts.
- Watch real users on real devices. Note where they hesitate, zoom or scroll too much.

**After launch.** Track bounce rate, time on page and conversion drop-off by device, and act when mobile lags behind.
