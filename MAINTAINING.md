# Maintaining Haoqi Wang's academic homepage

This site is built with [al-folio](https://github.com/alshedivat/al-folio) v1.x (Jekyll).
It is currently **private / local-only**. Do not publish or push to a public repository until Haoqi approves.

## Where things live

| Content | File |
| --- | --- |
| Homepage text, profile, research interests | `_pages/about.md` |
| Publications (source of truth) | `_bibliography/papers.bib` |
| Manuscripts in preparation | bottom of `_pages/publications.md` |
| News items on the homepage | `_news/announcement_*.md` |
| CV page data | `_data/cv.yml` |
| Social links (email, Scholar, ORCID, GitHub) | `_data/socials.yml` |
| Site title, description, URL, Scholar name matching | `_config.yml` |
| Profile image | `assets/img/prof_pic.jpg` |

Other relevant settings in `_config.yml`:

- `url: https://hokie123.github.io` and `baseurl: ""` target a user site repo named `hokie123.github.io`.
- `scholar.last_name: [Wang]`, `scholar.first_name: [Haoqi, H.]` controls which author gets underlined.
- `imagemagick.enabled: false` because ImageMagick is not installed on this machine.
- `protect_email: true` splits the email address at build time.

## Local preview (Windows, this machine)

A portable Ruby 3.3.14 + MSYS2 toolchain is kept under `D:\DSBdata\DSBwork\tools`.
From the site directory:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\bin\jekyll_local.ps1 build
```

Then serve the result (for example):

```powershell
Start-Process -FilePath "D:\software\tool\DSB\DS Bot\resources\primary-runtime\dependencies\python\python.exe" `
  -ArgumentList "-m","http.server","4000","--bind","127.0.0.1" `
  -WorkingDirectory "D:\DSBdata\DSBwork\projects\al-folio\_site" -WindowStyle Hidden
```

Open <http://127.0.0.1:4000/>. Or double-click `preview.cmd` in the site directory to rebuild,
serve, and open the browser. The `bin/jekyll_local.ps1` script sets the gem, temp, and
MSYS2 PATH variables. `tools/dev/make_bib.py` is the helper used to regenerate
`_bibliography/papers.bib` from structured entries; edit the bib directly for small changes.

## Adding a publication

1. Add or update the entry in `_bibliography/papers.bib`. Use full author names, `doi`, and
   mark only the papers that should appear on the homepage with `selected = {true}`.
2. For an equal-contribution or corresponding-author note, set `annotation = {...}`.
3. Rebuild and check `/publications/` and the selected-papers block on the homepage.
4. If the paper is new, add a short item to `_news/` and update `_data/cv.yml` if it belongs
   in the CV's selected publications.

## Updating the CV

Edit `_data/cv.yml` (RenderCV format). Section names must match the renderer exactly:
`Education`, `Experience`, `Projects`, `Publications`, `Awards`, `Skills`, `Interests`.
Unknown section names render only a heading with no body.

## Update monitoring

- Google Scholar profile: <https://scholar.google.com/citations?user=9a2mNCkAAAAJ>
- ORCID record: <https://orcid.org/0009-0006-1302-0694>
- OpenAlex author ID for automated checks: `A5021880339` (may include false positives, so confirm
  every new record before adding it).

The site is ready to be published as a GitHub Pages user site: create a public repository named
`hokie123.github.io`, push this directory to its `main` branch, and enable Pages with
"GitHub Actions" as the source. The included `.github/workflows/deploy.yml` builds the site.
Change the repository visibility only after Haoqi explicitly asks for it.

## Open items

- Confirm current position/affiliation after September 2026.
- Replace the temporary HW monogram with a photo if desired.
- Confirm the third Chinese-language paper (西部人居环境学刊, 2025): authors, volume, issue, pages.
- Two 2023 Google Scholar entries appear to be earlier versions of the 2025/2026 papers
  "People and Place in Concert" and "Living Well by Design"; confirm whether to list them separately.
