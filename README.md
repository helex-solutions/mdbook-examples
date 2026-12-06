# mdbook examples

Small sites built with [mdbook](https://github.com/helex-solutions/mdbook), ordered from
the simplest to the most complete. Each folder is a whole project: copy one and change
the text.

| # | Example | Shows |
|---|---|---|
| 1 | [01-one-page](01-one-page) | A single `README.md` and three lines of config |
| 2 | [02-small-book](02-small-book) | Folders, a generated menu, search, a skin |
| 5 | [05-linked-notes](05-linked-notes) | Links between notes, "Linked from", the link graph, a bibliography |
| 6 | [06-course-quiz](06-course-quiz) | A course whose lessons end in a self-check (`quiz` plugin) |
| 7 | [07-api-handbook](07-api-handbook) | Requests the reader can run from the page (`http-run` plugin) |
| 8 | [08-private-course](08-private-course) | Sign-in, a teachers-only section, comments, page feedback, formulas, `[[wikilinks]]` with an embed, a FHIR questionnaire, a graded quiz and a results table (needs the next mdbook release) |

More are planned: rich pages, two languages, a course, a private course.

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
script builds it. Examples 5 and 7 need v1.11.0 or newer, example 6 needs v1.12.0, example 8 needs the release after v1.13.0.

## License

MIT — copy any example as the start of your own site.
