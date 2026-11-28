# Decision Log

Statuses: ✅ Decided · 🟡 Proposed (awaiting approval) · ❓ Open

Defaults for Q1–Q7 and all proposed decisions were accepted by the user on 2026-11-24.

| ID | Decision | Status | Ref |
|---|---|---|---|
| DL1 | Product is a decision room, not a marketplace. Property research = core engine, not an agent | ✅ (brief) | PRD §1 |
| DL2 | Phase 1 = docs only, no code or dependencies | ✅ | — |
| DL3 | 7-state claim status model (adds Estimated + Assumption to master-prompt taxonomy) | ✅ | AI §4 |
| DL4 | Two axes, Fit band + Evidence confidence. No single opaque score | ✅ | AI §6 |
| DL5 | Deterministic engine decides, LLM explains with mandatory claim citations | ✅ | AI §1 |
| DL6 | Fictional, labelled 10-property dataset with seeded issues. No scraping | ✅ | ROADMAP §4 |
| DL7 | Next.js + TS + Tailwind + shadcn/ui, seed data in repo, Vercel | ✅ | TECH §1 |
| DL8 | Gemini Flash behind a swappable adapter + cached fallback mode | ✅ | API §2.1 |
| DL9 | Leaflet/OSM map, precomputed commute estimates. No Google Maps | ✅ | API §2.3 |
| DL10 | No auth in MVP. Local profile counts as "onboarded" | ✅ | PRD G5 |
| DL11 | Investor = lightweight lens (stretch), primary = end-use buyer | ✅ | PRD §6 |
| DL12 | Tavily/live search postponed | ✅ | API §2.8 |
| DL13 | Design system finalised only from `design.md` | ✅ | DESIGN |
| DL14 | City = Bengaluru. Persona = dual-income couple (Bellandur + Whitefield), ₹85L, 2–3 BHK | ✅ | PRD §2 |
| DL15 | Real locality names, fictional projects/builders, simulated infrastructure (all labelled) | ✅ | PRD G3 |
| DL16 | Deploy to a public Vercel URL. The demo must also run in cached mode with no API key | ✅ | TECH §6 |

| DL17 | Build time box is about 2–3 hours. Time-boxed plan and cuts in ROADMAP §1–2 | ✅ (Q8 answered) | ROADMAP |
| DL18 | Design system = design.md "Zero Interface", applied to a mobile app | ✅ (Q9 supplied) | DESIGN |
| DL19 | Resolutions C1–C9 for design.md conflicts (charcoal accent, contrast fix, status palette, shadow, SVG imagery, label size, landing layout only for welcome/judge view, light only, voice with text fallback) | 🟡 | DESIGN §7 |
| DL20 | AI in cached mode by default. Live Gemini optional | 🟡 | ROADMAP §2 |

| DL21 | Node/npm/git were not installed, so the build switched to a **no-build web app** (`app/`: plain HTML/CSS/JS, no dependencies), published as a private claude.ai artifact instead of on Vercel. Supersedes DL7 and DL16 | ✅ (user chose, 2026-11-24) | — |
| DL22 | AI runs in grounded template mode only (rule-based parser, detectors, Advisor). No LLM is called | ✅ | AI §1 |

| DL23 | Investment journey added (supersedes DL11 "lens only"). Shared engine and UI. Investor criteria are rental yield, rental demand, development potential and delivery certainty, weighted by goal. Rent comes from simulated comparables (Sourced), yield is calculated (Estimated, gross, method shown), and appreciation is never forecast | ✅ (user, 2026-11-24) | engine.js `investCriteria` |

| DL24 | City moved from Bengaluru to **Delhi NCR** (supersedes DL14/DL15 location). Real localities and roads (Gurugram sectors, Sohna, Noida, Faridabad, Ghaziabad). Persona offices: Cyber City + Sohna Road. Projects, builders, developments and registry IDs stay fictional. Registration cost assumption is ~7% | ✅ (user, 2026-11-25) | data.js |

| DL25 | Visual system switched to **"Zapier Warm Automation"** (supersedes the "Zero Interface" palette, the navy CTA and the white-only background). Creme canvas #fffefb, warm ink #201515, sand borders, Inter + JetBrains Mono, pill buttons, orange #ff4f00 CTAs with dark text (5.4:1, white text failed AA at 3.3:1), orange inset tab underlines. Dark mode kept and retuned to warm charcoal. Cards use 12px radius (the file's "pill cards" can't hold content). Degular Display and GT Alpina are licensed fonts, so Inter 700 tight stands in. Secondary text darkened #939084 to #6f6b61 for AA | ✅ (user, 2026-11-28) | styles.css |

| DL26 | Visual system switched again to **"Soft UI Evolution"** (supersedes DL25, user disliked the warm/orange look). Soft base #F6F9FC with white cards and soft shadows, charcoal ink #1F2933, system font + JetBrains Mono, 10px buttons, 12px cards, 20px chips. Soft blue #87CEEB CTAs with dark text (9:1); #1F6F99 for blue text and links. Soft pink #FFB6C1 marks AI content (not used as text: 1.7:1 would fail AA). Soft green #90EE90 for on-switches. Issue notes use a soft amber tint so warnings don't look like AI. Dark mode retuned to cool charcoal | ✅ (user, 2026-11-28) | styles.css |

| DL27 | Visual direction set from the user's two real-estate app references (supersedes DL25 and DL26): **pure white page**, soft grey #F5F5F2 cards, dark olive #2F3428 pill CTAs with white text, Plus Jakarta Sans, 20–24px rounded cards, a floating pill bottom nav, white circular icon buttons, and spec pills and tiles. **Sample property photos** from Unsplash (Unsplash License) are labelled "Sample photo", with the SVG illustration as an automatic fallback (the claude.ai artifact blocks external images). A toast bug was fixed (toasts were wiped by the redraw) | ✅ (user, 2026-11-28) | styles.css, app.js |

| DL28 | **Cohesion rules** applied app-wide: white page; soft grey borderless cards; white inner rows and pills; dark olive only for primary CTAs and selected controls; semantic colour (green, amber, red, slate) only on small icons, dots and short labels; one shared issue note (white row, coloured icon, neutral text); light next-step pill; row lists inside grouped grey cards; Discover uses thumbnail rows like the Shortlist; Notifications have no side bars or coloured caps; Compare uses coloured text rather than tinted badges; onboarding tiles are borderless with an ink ring when selected; AI cards have no decorative edges | ✅ (user, 2026-11-28) | styles.css "Cohesion pass" |

| DL29 | Product renamed **Nestwise** (from "Home Buying Decision Room"). Logo mark: a house with a tick on dark olive. Tagline kept: "Find less. Know more. Decide better." UI phrases "decision room" are retired ("Your home search", "Find my homes") | ✅ (user, 2026-11-28) | app.js, index.html |

## Open questions
None blocking. Waiting on approval of DL19–DL20 and the go-ahead to start building.
