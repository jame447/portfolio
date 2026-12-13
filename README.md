# Portfolio site — Thiraphat Thongsing

One page, no build step, no framework. Open `index.html`.

```
site/
  index.html     structure + all copy
  style.css      design system (paper / cobalt / ink)
  assets/        duotone figures, web-sized
```

## Design system

| Token | Value | Use
|---|---|---|
| `--paper` | `#F4F1EA` | page ground |
| `--ink` | `#101016` | body text, rules |
| `--cobalt` | `#0809F0` | accents, contact block |
| `--tint` | `#CED0FA` | secondary text on cobalt |
| `--grey` | `#686874` | captions, meta |

Type: **Anton** (display), **Montserrat** (body), **Space Mono** (labels, numbers),
**Kanit** (Thai). Loaded from Google Fonts — the four families also exist inside
Canva, so the deck and the site stay in sync.

Layout: 12-col max-width 1440, hairline rules instead of boxes, numbers set as
display type, images are duotone (cobalt → tint) so figures read as one system.

## Editing

- Copy: search the HTML for the section id (`index`, `profile`, `work`, `notes`, `caps`, `contact`).
- Figures: replace the file in `assets/` and keep the same filename.
- Colours and spacing: all in `:root` at the top of `style.css`.
- Reveal on scroll is 14 lines of vanilla JS at the bottom of the page; delete it and
  everything still renders, just without the fade.

## Publish

Drop the `site/` folder on Netlify Drop, Cloudflare Pages, or GitHub Pages
(push the folder, enable Pages on the branch). No environment variables, no server.

## Verified numbers on the page

Score 79.53 / 100, rank 12 / 56, integration 52.8 / 55 — official TGR 2026 score report.
C₀ 10.72 pF, slope 0.00137724 pF/ns, offset 1.1510 pF, R² 0.999050 — firmware constants and
LCR bench points. 13 / 13 acceptance tests, 97 % pass — door lock trial log.
GPA 3.04, 85 credits — KMITL transcript.

## Interaction

- Click any figure for a full-size lightbox (`<dialog>`, Esc or Close to exit).
- Progress bar at the top tracks scroll; nav underlines the section in view.
- Project 07 carries a live RF link diagram (inline SVG, no libraries): click a sensor
  node or press Enter on it to animate a packet across the air, then watch the LCD,
  relay and siren chips and the frame log react. Mobile scrolls the diagram sideways.
- Cards and rows reveal on scroll. No JS libraries — ~40 lines total.

## Images

Natural colour, no duotone. `assets/` holds the resized originals; regenerate with
`python` and any resizer if the sources change.
