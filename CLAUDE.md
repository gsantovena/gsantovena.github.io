# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

Personal website, blog, and resume of Gerardo Santoveña (DevOps & Site Reliability Engineer, Guatemala),
built with Jekyll and the Minimal Mistakes theme and deployed to GitHub Pages at
`https://gsantovena.github.io`.

- **Static Site Generator**: Jekyll 4.3.3
- **Theme**: `minimal-mistakes-jekyll` gem (4.26.x), "mint" skin
- **Ruby**: 3.4 (set in `.github/workflows/jekyll.yml`)
- **Bundler**: 2.6.9 (`BUNDLED WITH` in `Gemfile.lock`; the version that ships with Ruby 3.4)
- **Deployment**: GitHub Actions → GitHub Pages

## Commands

```bash
# Install dependencies
bundle install

# Serve locally with live reload (http://127.0.0.1:4000)
bundle exec jekyll serve --livereload

# Production build
JEKYLL_ENV=production bundle exec jekyll build --baseurl ""

# Generate the resume PDF (after a build; needs Chrome/Chromium, set CHROME_BIN to override)
# Writes _site/assets/files/resume.pdf
scripts/build-resume-pdf.sh _site ""

# Clean build output and caches
bundle exec jekyll clean
```

Note: `jekyll serve` rebuilds `_site` on every change and removes files Jekyll didn't generate
(such as `resume.pdf`). To inspect a PDF locally, build into a separate directory
(`bundle exec jekyll build -d <dir>`) and run the script against it.

## Site Structure

| Path | Purpose |
|---|---|
| `_pages/about.md` | About page, served as the **home page** (`permalink: /`) |
| `_pages/about-redirect.html` | Redirects the old `/about/` URL to `/` |
| `_pages/resume.md` | Resume (`/resume/`), with Download PDF / Print buttons |
| `_pages/posts.md` | List of all posts (`/posts/`) |
| `_pages/404.html` | Not-found page |
| `_posts/` | Blog posts, named `YYYY-MM-DD-title.md` |
| `tags/` | Tag archive page |
| `_data/navigation.yml` | Top navigation menu |
| `_config.yml` | Site settings, author profile, defaults, excludes |
| `assets/css/main.scss` | Theme import + all custom styles (typography, resume, print) |
| `scripts/build-resume-pdf.sh` | Renders `/resume/` to PDF with headless Chrome |
| `.github/workflows/jekyll.yml` | Build/deploy workflow |

Theme notes:
- The theme comes from the `minimal-mistakes-jekyll` gem. The `remote_theme` line in `_config.yml`
  has no effect because `jekyll-remote-theme` is not installed.
- To override theme styles, edit `assets/css/main.scss` (after the theme imports). Theme defaults
  live in the gem: `bundle info minimal-mistakes-jekyll --path`.
- Pagination is disabled (the home page is the About page); all posts are listed at `/posts/`.
- No comments system is enabled.

## Content Conventions

### Posts and pages
- Posts and pages default to the `single` layout with author profile, read time, and sharing
  (see `defaults` in `_config.yml`). The About page turns read time, sharing, and related posts off.
- Use `toc: true` front matter for a table of contents (the resume uses a sticky TOC limited to
  `##` headings via `toc_levels: 2`).

### Resume (`_pages/resume.md`)
- Sections: Professional Summary, Work Experience, AI-Assisted Engineering, Technologies, Certifications.
- Each job is a `###` company heading followed by a role/dates line with the `.job-meta` class.
  Several roles at one company go under a single heading, one `.job-meta` line per role:

  ```markdown
  ### Company

  **Job Title** · 2020 – Present
  {: .job-meta}

  * Action-verb bullet...
  ```
- Technologies are grouped as `* **Category:** item, item` lines, sorted alphabetically within each category.
- Keep the resume to about 3 PDF pages; check the PDF after substantial changes.

### Resume PDF
- The PDF is the `/resume/` page printed with the `@media print` rules in `assets/css/main.scss`.
- `.resume-print-header` (name and contact details) appears only in print; `.resume-actions`
  (Download PDF / Print buttons) appears only on screen.
- CI generates it on every build; the PDF is a build artifact and is never committed.

## CI/CD

`.github/workflows/jekyll.yml`:
- **Pull requests to `main`**: build + resume PDF only (no deploy); the PDF is uploaded as the
  `resume-pdf` workflow artifact for review.
- **Pushes to `main`** (and manual runs): build, generate PDF, deploy to GitHub Pages.
- Default token permissions are read-only; only the deploy job has `pages: write` / `id-token: write`.
- Third-party actions are pinned to commit SHAs (with the version in a comment); keep that pattern.
- The build uses the Chrome that comes preinstalled on `ubuntu-latest` runners for the PDF step.

## Dependencies & Security

Security minimums are set in the `Gemfile` so they hold even if the lockfile is regenerated:

| Gem | Constraint |
|---|---|
| `rexml` | `>= 3.3.9` |
| `uri` | `>= 0.13.3` |
| `json` | `>= 2.21.2` |
| `faraday` | `>= 2.14.3` |
| `concurrent-ruby` | `>= 1.3.7` |

Transitive gems (e.g. `addressable`) are kept current through Dependabot PRs to `Gemfile.lock`.

When fixing a Dependabot alert:
1. Branch: `git checkout -b fix/<gem>-security-vulnerability`
2. Add or raise the minimum in `Gemfile` if it's a direct dependency, then `bundle update <gem>`
   (use `--conservative` to avoid unrelated upgrades)
3. Verify: `JEKYLL_ENV=production bundle exec jekyll build --baseurl ""`
4. Open a PR; the PR build check must pass before merging

All gems must stay compatible with Ruby 3.4 (the CI version).

## Git Workflow

- `main` is production and auto-deploys; never commit directly to it.
- Use feature branches (`feature/...`, `fix/...`, `chore/...`) and open a PR for every change.
- PRs are merged with merge commits; delete the branch after merging.

Commit message format:

```
<Type>: <Short description>

<Detailed explanation if needed>

🤖 Generated with [Claude Code](https://claude.com/claude-code)

Co-Authored-By: Claude <model name> <noreply@anthropic.com>
```

Use the name of the Claude model actually doing the work in the `Co-Authored-By` line.

## Troubleshooting

- **`Could not find <gem> in locally installed gems`**: run `bundle install`.
- **Bundle install fails**: check `ruby -v` (3.4+), then `bundle clean --force && bundle install`.
- **Stale or odd output**: `bundle exec jekyll clean`, then rebuild.
- **`_config.yml` changes not applied**: restart `jekyll serve` (config is not live-reloaded).
- **Deploy or PR check fails**: read the GitHub Actions log; the PDF step fails if `/resume/`
  is missing or Chrome can't render it.
