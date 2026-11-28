# Soft UI Evolution (design reference, supplied 2026-11-28)

The user supplied this design system in chat. It replaced "Zapier Warm Automation" the same day. Kept here as the source of truth for tokens in `app/styles.css`.

- **Colours:** Soft Blue `#87CEEB` (accent, links, focus), Soft Pink `#FFB6C1` (listed as "primary text"), Soft Green `#90EE90` (supporting)
- **Typography:** System UI stack (-apple-system, sans-serif). H1 2.25rem/700, body 1rem/1.6 (max 72ch), labels 0.875rem/500, monospace JetBrains Mono. Hero clamp(2.5rem, 5vw, 4rem), H2 1.5rem, small 0.875rem
- **Rounded:** sm 10px, md 20px, lg 30px. Base radius 10px. "Do: border-radius 8–12px"
- **Primary button:** rounded 10px, accent fill, hover 8% darken + lift shadow, active -1px press, weight 600, no glows
- **Secondary button:** outline, 1.5px muted border
- **Cards:** 10px radius, surface background, shadow 0 2px 12px rgba(0,0,0,0.06), 1px border
- **Inputs:** label above, 1px border, focus ring 2px accent offset 2px, error text in semantic red
- **Navigation:** active item has an accent indicator and weight 500
- **Motion:** ease-out 200–300ms, entry fade + translateY(16px) 420ms, list stagger 80ms, page fade 200ms, transform/opacity only
- **Elevation:** "Improved shadows (softer than flat, clearer than neumorphism)". WCAG AA/AAA, visible focus
- **Layout:** 8px base, z-index base 0 / sticky 100 / overlay 200 / modal 300 / toast 500, collapse under 768px
- **Don'ts:** no emojis, no pure black, accent saturation ≤ 80%, no 3 equal columns, no `h-screen`, no AI clichés, no lorem ipsum
- **Light/Dark:** both supported
