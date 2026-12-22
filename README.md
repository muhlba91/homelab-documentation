# Homelab: Documentation

[![Build status](https://img.shields.io/github/actions/workflow/status/muhlba91/homelab-documentation/pipeline.yml?style=for-the-badge)](https://github.com/muhlba91/homelab-documentation/actions/workflows/pipeline.yml)
[![License](https://img.shields.io/github/license/muhlba91/homelab-documentation?style=for-the-badge)](LICENSE)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/muhlba91/homelab-documentation/badge?style=for-the-badge)](https://scorecard.dev/viewer/?uri=github.com/muhlba91/homelab-documentation)

This repository contains the documentation of the homelab and AS201421, built with [Hugo](https://gohugo.io) and the [Hextra](https://imfing.github.io/hextra/) theme. It is published at <https://muhlba91.github.io/homelab-documentation/>.

---

## Requirements

- [mise](https://mise.jdx.dev)

## Repository Layout

- `content/docs/`: the pages, one directory per section
- `hugo.yaml`: the site configuration, including the menu
- `archetypes/`: the template for new pages
- `layouts/_partials/toc.html`: a copy of the theme's partial with a fixed edit link, required since Hugo v0.173.0

## Writing Pages

- Describe the design and its reasons. Values that change often stay in the repository that defines them.
- Describe the target design and mark everything that does not exist yet as planned.
- State each fact on one page and link to it from others.
- Set `weight` in the front matter to order pages.
- Leave out credentials, lists of individual devices, firewall rules and details of security devices.

---

## Continuous Integration and Automations

- [GitHub Actions](https://docs.github.com/en/actions): lint, scan for secrets and build every change, and deploy `main` to GitHub Pages
- [Renovate Bot](https://github.com/renovatebot/renovate): updates tools, Hugo modules, actions and pre-commit hooks

## Development

Tool versions (Go, Hugo, Python, actionlint, gitleaks, pre-commit, rumdl) are managed with mise: run `mise trust` and `mise install` once, then use the usual commands. Go is only needed to download the theme, Python only to run pre-commit.

```bash
# install the git hooks
pre-commit install

# serve the site locally and reload on changes
make serve

# run all linters, the secret scan and the build
make check
```

`make help` lists all targets. A new page is created with `hugo new content docs/<section>/<page>.md`.
