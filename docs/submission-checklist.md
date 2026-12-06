# Submission checklist

Everything code-side is committed locally. These are the steps that need your
accounts, your review, and a push.

## 1. Review the local branches

| Repo | Branch | Commits |
|---|---|---|
| ApexWash | `profile-readiness` | schema/test fix, CI workflow, API/schema docs |
| Sntino | `profile-readiness` (based on `main`) | CI workflow + README badge |
| CampusFlow | `profile-readiness` | CI workflow + README badge |
| Portfolio | `main` | initial site, evidence/case study, application docs |

Run the checks one last time:

```sh
cd /home/sntino/apexwash && go vet ./... && go test -race ./...
cd /home/sntino/campusflow-roland && python3 -m unittest discover -s tests
cd /home/sntino/portfolio && ./build.sh
```

Sntino has no local Node runtime, so its lint/typecheck/test will be verified by
the first CI run. If that run is red, fix it before merging.

## 2. Push and merge

Push each branch, open a pull request, and merge only after CI is green:

```sh
git -C /home/sntino/apexwash push -u origin profile-readiness
git -C /home/sntino/sntino push -u origin profile-readiness
git -C /home/sntino/campusflow-roland push -u origin profile-readiness
```

- ApexWash and CampusFlow: merge into `main`.
- Sntino: the branch was rebased onto the current `origin/main`, which already
  includes the Go/Python stack merge. Merging this PR adds the three-job CI
  workflow. Your local `main` is five commits behind; run
  `git switch main && git pull` when convenient.
- After merging, the README badges and the portfolio links to `main` resolve.

## 3. GitHub profile

- [ ] Confirm ApexWash, Sntino and CampusFlow are public by opening them in a private browser window.
- [x] Keep the hospital and Igede repositories private and unlinked. The portfolio marks them "private" with no source link.
- [x] Publish the profile README at https://github.com/wib3/wib3 — it renders at https://github.com/wib3. The repo already had a README, so its content was merged rather than discarded.
- [ ] Pin ApexWash, Sntino and CampusFlow on your profile. Pin ApexWash first.
- [ ] Add repository topics: `go`, `python`, `backend`, `rest-api`, `sqlite`, `nextjs`, `testing`.
- [ ] Check the Actions tab: all three workflows should be green after the merge.

## 4. Portfolio deployment

Live at **https://wealth-ibe.netlify.app/**. The repository is
https://github.com/wib3/portfolio. Netlify builds and publishes `public/` from
`netlify.toml` on every push to `main`.

- [x] Create and push the portfolio repository.
- [x] Connect the repository to Netlify and confirm the live URL returns the portfolio.
- [x] Disable the GitHub Pages mirror; Netlify is the only production host.
- [x] Replace the `[PORTFOLIO URL]` placeholders in the LinkedIn, CV and profile drafts with the Netlify URL.
- [ ] Open the deployed page at phone width and confirm there is no sideways scrolling.

## 5. LinkedIn

- [ ] Update the headline and About from [`linkedin-profile.md`](linkedin-profile.md).
- [ ] Replace the vague "Learning Software development" experience entry with the detailed Learn2Earn bullets.
- [ ] Add Featured links: portfolio, ApexWash live demo, ApexWash repo, GitHub.
- [ ] Add skills: Go, Python, PostgreSQL, SQLite, REST APIs, Docker, Linux, GitHub Actions.
- [ ] Set a custom public profile URL.
- [ ] Ask a CampusFlow teammate for a recommendation mentioning the shared work.

## 6. CV

- [x] Fill dates and education in [`cv-draft.md`](cv-draft.md); no placeholders remain.
- [x] Export to a one-page A4 PDF: `/home/sntino/Documents/Wealth-Ibe-CV.pdf` (kept local, not committed).
- [x] Check the embedded links; ApexWash docs links resolve after PR #1 merges.
- [x] Confirm testing, authentication, schema design and deployment each appear.
- [ ] Review the PDF once more before uploading it to the submission form.

## 7. Final reviewer simulation

Do this logged out, the way a reviewer will:

- [ ] Open https://github.com/wib3/apexwash — README shows live link, CI badge, schema, API docs.
- [ ] Open the live demo; allow 20–30 seconds for the Render cold start.
- [ ] Run the API walkthrough: guest 401, then signup → cookie → 200.
- [ ] Open Sntino and CampusFlow; both show green CI and readable READMEs.
- [ ] Open the portfolio; the ApexWash card links to the case study, and no link points to a private repo.
- [ ] Check that no CV or LinkedIn claim mentions a project or metric you cannot back up.

## Deliberately not done

- No changes to the hospital or Igede repositories.
- No pushes, merges, repository visibility changes, or profile changes were made for you.
- No invented metrics, employers, degrees, or dates.
