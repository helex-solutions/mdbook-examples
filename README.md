# mdbook examples

Small sites built with [mdbook](https://github.com/helex-solutions/mdbook), ordered from
the simplest to the most complete. Each folder is a whole project: copy one and change
the text.

| # | Example | Shows |
|---|---|---|
| 1 | [01-one-page](01-one-page) | A single `README.md` and three lines of config |
| 2 | [02-small-book](02-small-book) | Folders, a menu generated from them, search, a skin |
| 3 | [03-rich-pages](03-rich-pages) | Callouts, folds, tabs, link lists, card grids, merged table cells, footnotes, code that names its file, Mermaid, a PDF as a page, an mdBook-style `SUMMARY.md`, drafts kept out, a footer and extra menu entries (needs v1.15.0) |
| 4 | [04-two-languages](04-two-languages) | English at `/` and Lithuanian under `/lt/`, a language switcher, a menu per language, translations under other names paired by `translationOf:` (needs v1.16.0) |
| 5 | [05-linked-notes](05-linked-notes) | Links between notes, "Linked from", the link graph, a bibliography, a formula (`math` plugin), Giscus comments kept in this repository's Discussions |
| 6 | [06-course-quiz](06-course-quiz) | A course whose lessons end in a self-check, an opening talk as slides, prerequisites, an image embed, a questionnaire scored by expressions (needs v1.15.0) |
| 7 | [07-api-handbook](07-api-handbook) | Requests the reader can run from the page (`http-run` plugin) |
| 8 | [08-private-course](08-private-course) | Sign-in, a teachers-only section, comments, page feedback, formulas, `[[wikilinks]]` with an embed, a FHIR questionnaire, a graded quiz and a results table |
| 9 | [09-api-reference](09-api-reference) | An API reference from an OpenAPI document: one operation, a tag, a path, a schema, a webhook, the whole document with a filter, and a console; a second document whose console calls a real FHIR server (HAPI FHIR R4), its fields filled in from the document (needs v1.16.2) |
| 10 | [10-site-plugin](10-site-plugin) | A plugin kept in the site's own repository that adds pages (a glossary, a page list, a teachers-only page), rewrites text and adds a link to the top bar; a teachers-only image (needs v1.15.0) |
| 11 | [11-owliki-syntax](11-owliki-syntax) | A site built from an Owliki wiki export: the wiki's basic and advanced Markdown syntax pages, each example with its source in a fold, `page:` links, page attachments, includes, draw.io, PlantUML from the public server, tables with merged cells, concept tables filled from the public terminology server at `tx.helex.dev` (needs v1.16.0) |
| 12 | [12-docs-portal](12-docs-portal) | One site from two Owliki exports, each under its own address with its own menu: a generated home page, links from one wiki to the other, attachments kept apart, one wiki in two languages |
| 13 | [13-versioned-docs](13-versioned-docs) | Two versions of one handbook, the current one at `/` and an older one under `/v1/`: a version switcher that keeps the reader on the same page or the nearest page above it, and a note on the older pages (needs v1.16.0) |

## Recipes

Three features need a service besides mdbook. Each recipe in [`recipes/`](recipes) is a small site
with a `compose.yml` that starts the service too, so `docker compose up` in its folder runs the
whole thing on your machine. None needs a password or a key from outside.

| Recipe | Service | Shows |
|---|---|---|
| [pdf-export](recipes/pdf-export) | [md2pdf](https://github.com/helex-solutions/md2pdf) | A Download PDF button: a page, a section with a cover and contents, the whole site; a page that asks for landscape |
| [terminology](recipes/terminology) | a FHIR terminology server (HAPI FHIR, loaded from files) | Concept tables from a code system and a value set, filled in when the site is built, in two languages |
| [sign-in](recipes/sign-in) | Keycloak, with a realm imported from a file | Signing in through an identity provider, a section for one role, a reader refused and a reader let in |

The run scripts below do not build the recipes: they need their services running.

To publish an example from GitHub, GitLab, Codeberg or a Forgejo server, see
[Deployment](https://github.com/helex-solutions/mdbook/blob/main/docs/deployment.md).

## Run and check

Two scripts, same commands, different mdbook:

| Script | Uses | For |
|---|---|---|
| `./run-release.sh` | the exact published version named in [`MDBOOK_VERSION`](MDBOOK_VERSION) | what a reader who copies an example gets |
| `./run-local.sh` | an mdbook checkout in `../mdbook` (or `MDBOOK_HOME`) | features that are not released yet |

```bash
./run-release.sh                       # build every example; fail on any error or warning
./run-release.sh dev 02-small-book     # live preview of one example
./run-local.sh                         # the same check against the local checkout
./run-local.sh dev 05-linked-notes
```

With no arguments a script builds every example and exits non-zero if a build fails, if
mdbook reports a link that does not resolve, a citation key that is not in the
bibliography, a diagram that is missing or a concept table that was not filled, or if no page
comes out. Example 11's tables come from `tx.helex.dev`, so the check fails while that server is
down. Run it before pushing.

The release script installs the tag once under `.cache/`, the way the GitHub Action
does. `MDBOOK_VERSION=v1.9.0 ./run-release.sh` tries another tag. Both need Node 20 or newer.

An example that needs a newer mdbook than the one in `MDBOOK_VERSION` says so in
`.mdbook/requires` (a version, or `unreleased`). The release script skips it; the local
script builds it. Examples 7 and 12 need v1.11.0 or newer; 5 needs v1.13.0; 8 needs v1.14.0; 3, 6 and 10 need v1.15.0; 4, 11 and 13 need v1.16.0; 9 needs v1.16.2.

## Show them to an audience

`./demo.sh` starts one example at a time, opens it in the browser and prints what to point at
in the terminal. It uses the same mdbook as `./run-release.sh` (`MDBOOK=local` for the
checkout).

```bash
./demo.sh prepare          # before the talk: install mdbook, build the examples, pull the recipe images
./demo.sh tour             # 1, 2, 4, 3, 5, 6, 9, 13, 8, 12 — Enter moves to the next one
./demo.sh show 13          # one example
./demo.sh recipe sign-in   # a recipe with its service (Docker)
./demo.sh stop             # stop whatever the demo started
```

Each example stops the one before it. Examples run with `mdbook dev` on port 5173, except two:
13 is built and served as files on port 8080, because the version switcher needs every
version built; 8 runs `mdbook serve` with its `dev-gateway.mjs`, and opens the student *ann*
(port 5190) and the teacher *tamm* (port 5192). Recipes use port 8080.

## License

MIT — copy any example as the start of your own site.
