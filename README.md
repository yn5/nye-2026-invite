# nye-2026-invite

A poem inviting friends to New Year's Eve 2026, live at https://sufferforclimate.com. It's a single static page (`index.html` with inline CSS and JS) and has no build step. The poem and page copy are Dutch. Code, comments, docs and commits are English.

```
index.html     the site
og.jpg         link preview image (1200×630); source in tools/og-image.html, render with tools/og-image.sh
fonts/         self-hosted Latin subsets (woff2) + OFL licenses
vercel.json    response headers (noindex, caching)
.vercelignore  keeps README, tools/ and .github/ off the site
```

## Hosting

- **Vercel**: project `yn5s-projects/nye-2026-invite` (Hobby), Git-connected to this repo. A push to `main` deploys to production; other branches get preview URLs. Vercel handles TLS, redirects http to https, and redirects `www` to the apex with a 308. Fallback URL: https://nye-2026-invite.vercel.app.
- **DNS** at Vimexx (registrar, default nameservers `ns.zxcs.*`). The record values come from Vercel → Settings → Domains:

  | Name  | Type  | Value                                  |
  | ----- | ----- | -------------------------------------- |
  | `@`   | A     | `216.198.79.1`                         |
  | `www` | CNAME | `50afbb673da48a90.vercel-dns-017.com.` |

## Not indexed, but with link previews

- Every response carries `X-Robots-Tag: noindex, nofollow, noarchive` (from `vercel.json`), and the page also has `<meta name="robots">`.
- There's deliberately no `robots.txt` Disallow. Crawlers have to be able to fetch the page to see the noindex, and link-preview bots (WhatsApp, iMessage, Slack) need to fetch it anyway.
- The preview comes from the `og:*` tags plus `og.jpg`. Keep `og:image` an absolute URL.

## Performance

Lighthouse CI (`.github/workflows/lighthouse.yml`, config in `.github/lighthouserc.json`) runs on every push and PR. It fails if Performance drops below 98, if Accessibility or Best Practices drop below 100, or if CLS goes above 0.01. SEO isn't checked, because noindex fails it on purpose. Run it locally with `npx @lhci/cli@0.15.x autorun --config=.github/lighthouserc.json`.

- No third-party requests. The display font is preloaded.
- The page stays `visibility: hidden` until Big Shoulders Display has loaded and `fitAll()` has run, or for at most 2.5 s. That's what keeps CLS at 0 despite type fitted by JS. Space Mono only sets small text, so it uses `font-display: swap` and isn't preloaded.
- If you add copy with characters outside Latin-1 and common punctuation, re-subset the fonts with fontTools `pyftsubset` (`--unicodes` covering the new characters, `--flavor=woff2`).

## Layout constraints

These keep mobile browsers (iOS Safari, Arc) from shifting the layout:

- Sizing depends on viewport **width** only, so don't use `vh`/`dvh` or scroll-snap. Collapsing toolbars change the height while you scroll.
- `fitAll()` sets each section's font size to fill the width, capped by `maxHeight(width)`. It reruns only when the width changes.
- Line height is `.86` and capitals are `.80em`, so `addGaps()` (run at the end of every fit) adds top padding to individual rendered lines that need it: below a line with a comma, semicolon or bracket, and on lines with an accented capital. When that falls mid-span (a wrapped line), the span is split into block lines where the browser broke it. The amounts (`DROP`, `ACCENT`) are font metrics, so re-measure them if you change the font.
- `paint()` syncs `<html>` `background-color` and `meta[name=theme-color]` to the section at the top of the viewport, because Safari tints its bars and overscroll areas from the page background.
- Line reveal delays use the custom property `--d`, applied only in the `.in` rule. An inline `transition-delay` would animate font-size changes while `fitAll()` measures them.

## Design options

The five original design explorations (`options/`, with an overview page at `options/index.html`) live only in the root commit. The live site is option 5. To restore them locally:

```sh
git checkout $(git rev-list --max-parents=0 HEAD) -- options
```
