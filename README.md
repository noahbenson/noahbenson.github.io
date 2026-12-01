# noahbenson.github.io

Source for [nben.net](https://nben.net), Noah C. Benson's personal site.

The site is built with Jekyll and deployed to GitHub Pages by
`.github/workflows/pages.yml`.

## Local development

Local builds run in Docker, so no host Ruby installation is required:

```bash
./run.sh                 # http://localhost:4000
```

To build without serving:

```bash
docker compose run --rm site bundle exec jekyll build --trace
```

The generated site is written to `_site/`.

## Deployment

Pushes to `master` trigger the Pages workflow, which builds with Ruby 3.4 and
deploys the artifact. The GitHub Pages source must be set to "GitHub Actions"
(Settings → Pages → Build and deployment). The custom domain `nben.net` is
configured in the repository's Pages settings.

## Layout

- `_posts/` — dated blog posts
- `_layouts/`, `_includes/`, `_sass/`, `style.scss` — templates and styles
- `docs/neuropythy/html`, `docs/pimms/html` — prebuilt Sphinx documentation,
  served as static files
- `Gemfile`, `Gemfile.lock` — pinned Jekyll dependencies

`_site/`, `vendor/`, and `.jekyll-cache/` are generated and not committed.
