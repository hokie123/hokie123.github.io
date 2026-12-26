# Maintaining Haoqi Wang's academic homepage

This site is built with [al-folio](https://github.com/alshedivat/al-folio) v1.x (Jekyll).
It is live at <https://hokie123.github.io/> (public GitHub repository `hokie123/hokie123.github.io`).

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
| Homepage profile copy, facts, and research cards | `_pages/about.md` (`hero`, `research_areas`) |
| Figma-inspired UI theme | `assets/css/figma.css` |
| Font/CSS loader | `_includes/head.liquid` |
| Custom homepage layout | `_layouts/about.liquid` |
| Navigation bar | `_includes/header.liquid` |
| Footer | `_includes/footer.liquid` |
| Full-bleed homepage wrapper | `_layouts/default.liquid` |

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

## UI theme

The site uses a custom Figma-inspired flat theme loaded from `assets/css/figma.css`. It keeps
the structure of an academic homepage and applies the graphic language of Figma: Inter Tight
display type, flat colour blocks, geometric accents, and the brand palette, without a
commercial landing-page structure. The layout overrides (`_layouts/about.liquid`,
`_layouts/default.liquid`, `_includes/head.liquid`, `_includes/header.liquid`,
`_includes/footer.liquid`) are local overrides of gem-owned files. Keep them in place; if
al-folio gems are updated, compare them with the gem versions.

- Brand palette: `#A259FF` purple, `#1ABCFE` blue, `#0ACF83` green, `#F24E1E` orange.
- Typography: Inter Tight for display headings, Inter for body text.
- Dark mode is supported through `html[data-theme="dark"]`.
- The profile header uses `assets/img/prof_pic.jpg` framed by flat colour shapes.
- Homepage copy is in `_pages/about.md` (`hero`, `research_areas`).

## GitHub publishing

The live site is served by GitHub Pages from the **`gh-pages` branch** of
`hokie123/hokie123.github.io`. The **`main` branch** holds the Jekyll source.
The GitHub token available on this machine does not have `workflow` scope, so the repository
does not use the al-folio GitHub Actions workflow; publishing is done locally:

1. Build: `powershell -File bin\jekyll_local.ps1 build` (or `preview.cmd`).
2. Commit the source change on the `publish` branch and push:
   `git push github publish:main`.
3. Rebuild the `_site` copy into `D:\DSBdata\DSBwork\projects\al-folio-gh-pages`, commit it,
   and push that branch to `gh-pages`:
   `git push github gh-pages`.

The local `site` branch keeps the full al-folio history and workflow files. The `publish`
branch is a single-commit snapshot used for GitHub. A future option is to add a token with
`workflow` scope and enable the included deploy workflow.

## Open items

- Confirm current position/affiliation after September 2026.
- Replace the temporary HW monogram with a photo if desired.
- Confirm the third Chinese-language paper (西部人居环境学刊, 2025): authors, volume, issue, pages.
- Two 2023 Google Scholar entries appear to be earlier versions of the 2025/2026 papers
  "People and Place in Concert" and "Living Well by Design"; confirm whether to list them separately.
