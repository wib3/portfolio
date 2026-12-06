# Wealth Ibe — Portfolio

A single-page portfolio for Wealth Ibe: dark, static, no framework, no build step
required to edit.

## Files

- `index.html` — the page itself. This is the source you edit.
- `build.sh` — wraps the page into a standalone document at `public/index.html`.
- `public/index.html` — generated; deploy this file (or the `public/` folder).

## Preview

```sh
./build.sh
python3 -m http.server 8000 --directory public
# open http://localhost:8000
```

Or just open `public/index.html` in a browser.

## Deploy

- **GitHub Pages:** push `public/index.html` to a `gh-pages` branch, or copy it to
  the root of a `wib3.github.io` repo.
- **Netlify / Cloudflare Pages / Vercel:** drag `public/` into the dashboard, or
  set the publish directory to `public` with no build command.

## Editing notes

- All colors and type choices live as tokens in the `:root` block at the top of
  `index.html`.
- Project cards are in the `#work` section; each links to its repo (and ApexWash
  to its live demo).
- Contact actions use a copy-to-clipboard button, so the email address works even
  where `mailto:` is blocked.
