# Wealth Ibe — Portfolio

Live: **https://wib3.github.io/portfolio/**

A single-page portfolio for Wealth Ibe: dark, static, no framework, no build step
required to edit.

## Files

- `index.html` — the page itself. This is the source you edit.
- `assets/portrait.jpg` — the About-section portrait (cropped square, optimized).
- `build.sh` — wraps the page into a standalone document at `public/index.html` and copies `assets/` to `public/assets/`.
- `netlify.toml` — Netlify build settings (run `sh build.sh`, publish `public/`).
- `public/index.html` — generated; deploy this file (or the `public/` folder).
- `docs/linkedin-profile.md` — ready-to-paste LinkedIn headline, About and experience bullets.
- `docs/cv-draft.md` — one-page CV draft with placeholders.
- `docs/submission-checklist.md` — push, deploy and profile steps that need your accounts.
- `github-profile/README.md` — profile README for a public `wib3/wib3` repository.

## Project evidence

The portfolio links only public repositories. The hospital and Igede projects are
private and appear as "private work" cards with no source link. The ApexWash case
study links to its OpenAPI contract, schema and API walkthrough on GitHub.

## Preview

```sh
./build.sh
python3 -m http.server 8000 --directory public
# open http://localhost:8000
```

Or just open `public/index.html` in a browser.

## Deploy

- **Netlify:** connect the GitHub repository; `netlify.toml` runs `sh build.sh`
  and publishes `public/`. Deploys on every push to `main`.
- **GitHub Pages:** every push to `main` also runs
  [`.github/workflows/pages.yml`](.github/workflows/pages.yml), which deploys to
  https://wib3.github.io/portfolio/ (kept as a mirror until Netlify is verified).
- **Other static hosts:** drag `public/` into the dashboard, or set the publish
  directory to `public` with no build command.

## Editing notes

- All colors and type choices live as tokens in the `:root` block at the top of
  `index.html`.
- Project cards are in the `#work` section; each links to its repo (and ApexWash
  to its live demo).
- Contact actions use a copy-to-clipboard button, so the email address works even
  where `mailto:` is blocked.
