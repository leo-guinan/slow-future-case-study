# Slow Future Research — Case Study 001 site

Clean deploy repo for https://study.ideanexusventures.com/
Cloudflare Pages project: `slow-future-case-study`

## Layout
- `site/` — deploy root (built output; only public files)
  - `index.html` — Case Study 001: Opendoor
  - `ledger/index.html` — Active Ledger v1
  - `styles.css`
- `scripts/build.sh` — rebuilds `site/` from the canonical markdown source
- `wrangler.toml` — Pages config (`pages_build_output_dir = "site"`)

## Source of truth
Content is authored in `beamline-lab/open_thesis_experiment/`:
- `case_study_001_open.md` → `site/index.html`
- `active_ledger_v1.md` → `site/ledger/index.html`

Edit the markdown there, then run `./scripts/build.sh` to regenerate this repo's
`site/`, commit, and deploy via wrangler.

## Deploy
```
./scripts/build.sh
npx wrangler pages deploy site --project-name=slow-future-case-study --commit-dirty=true
```
Verify at https://study.ideanexusventures.com/ after deploy (cache-bust).
