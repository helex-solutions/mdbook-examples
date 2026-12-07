# mdbook examples

Small sites built with [mdbook](https://github.com/helex-solutions/mdbook), ordered from
the simplest to the most complete. Each folder is a whole project: copy one and change
the text.

| # | Example | Shows |
|---|---|---|
| 1 | [01-one-page](01-one-page) | A single `README.md` and three lines of config |
| 2 | [02-small-book](02-small-book) | Folders, a menu generated from them, search, a skin |
| 3 | [03-rich-pages](03-rich-pages) | Callouts, folds, tabs, link lists, card grids, merged table cells, footnotes, code that names its file, Mermaid, a PDF as a page, an mdBook-style `SUMMARY.md`, drafts kept out, a footer and extra menu entries (needs the next mdbook release) |
| 4 | [04-two-languages](04-two-languages) | English at `/` and Lithuanian under `/lt/`, a language switcher, a menu per language |
| 5 | [05-linked-notes](05-linked-notes) | Links between notes, "Linked from", the link graph, a bibliography, a formula (`math` plugin) |
| 6 | [06-course-quiz](06-course-quiz) | A course whose lessons end in a self-check, an opening talk as slides, prerequisites, an image embed, a questionnaire scored by expressions (needs the next mdbook release) |
| 7 | [07-api-handbook](07-api-handbook) | Requests the reader can run from the page (`http-run` plugin) |
| 8 | [08-private-course](08-private-course) | Sign-in, a teachers-only section, comments, page feedback, formulas, `[[wikilinks]]` with an embed, a FHIR questionnaire, a graded quiz and a results table |
| 9 | [09-api-reference](09-api-reference) | An API reference from an OpenAPI document: one operation, a tag, a path, a schema, a webhook, the whole document with a filter, and a console |
| 10 | [10-site-plugin](10-site-plugin) | A plugin kept in the site's own repository that adds pages (a glossary, a page list, a teachers-only page), rewrites text and adds a link to the top bar; a teachers-only image (needs the next mdbook release) |
| 11 | [11-owliki-syntax](11-owliki-syntax) | A site built from an Owliki wiki export: the wiki's basic and advanced Markdown syntax pages, each example with its source in a fold, `page:` links, page attachments, includes, draw.io, PlantUML from the public server, tables with merged cells (needs the next mdbook release) |

Not shown here, because each needs a service of your own to build or to read: PDF export
(an md2pdf server), terminology tables (a FHIR terminology server), Giscus comments (a
GitHub repository with Discussions), sign-in with a real
identity provider (examples 8 and 10 stand in a local gateway), and multi-space portals
(several Owliki exports to build from). Example 11 shows how terminology includes look
without their service. The
[mdbook README](https://github.com/helex-solutions/mdbook#readme) covers each.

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
bibliography or a diagram that is missing, or if no page comes out. Run it before pushing.

The release script installs the tag once under `.cache/`, the way the GitHub Action
does. `MDBOOK_VERSION=v1.9.0 ./run-release.sh` tries another tag. Both need Node 20 or newer.

An example that needs a newer mdbook than the one in `MDBOOK_VERSION` says so in
`.mdbook/requires` (a version, or `unreleased`). The release script skips it; the local
script builds it. Examples 5 and 7 need v1.11.0 or newer; 4, 8 and 9 need v1.14.0; 3, 6, 10 and 11 need the next release.

## License

MIT — copy any example as the start of your own site.
