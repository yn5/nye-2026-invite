# sufferforclimate.com

A New Year's poem as a single static page: `index.html` with inline CSS and JS, no build step. The poem and page copy are Dutch. Code, comments, docs and commits are English.

## Hosting

- **Vercel**: project `yn5s-projects/sufferforclimate` (Hobby), Git-connected to this repo. A push to `main` deploys to production; other branches get preview URLs. Vercel handles TLS, redirects http to https, and redirects `www` to the apex with a 308.
- **DNS** at Vimexx (registrar, default nameservers `ns.zxcs.*`). The record values come from Vercel → Settings → Domains:

  | Name  | Type  | Value                                  |
  | ----- | ----- | -------------------------------------- |
  | `@`   | A     | `216.198.79.1`                         |
  | `www` | CNAME | `50afbb673da48a90.vercel-dns-017.com.` |

## Layout constraints

These keep mobile browsers (iOS Safari, Arc) from shifting the layout:

- Sizing depends on viewport **width** only, so don't use `vh`/`dvh` or scroll-snap. Collapsing toolbars change the height while you scroll.
- `fitAll()` sets each section's font size to fill the width, capped by `maxHeight(width)`. It reruns only when the width changes and once after the web fonts load.
- `paint()` syncs `<html>` `background-color` and `meta[name=theme-color]` to the section at the top of the viewport, because Safari tints its bars and overscroll areas from the page background.
- Line reveal delays use the custom property `--d`, applied only in the `.in` rule. An inline `transition-delay` would animate font-size changes while `fitAll()` measures them.

## Design options

The five original design explorations (`options/`, with an overview page at `options/index.html`) live only in the root commit. The live site is option 5. To restore them locally:

```sh
git checkout $(git rev-list --max-parents=0 HEAD) -- options
```
