# mdbook examples

Small sites built with [mdbook](https://github.com/helex-solutions/mdbook), ordered from
the simplest to the most complete. Each folder is a whole project: copy one and change
the text.

| # | Example | Shows |
|---|---|---|
| 1 | [01-one-page](01-one-page) | A single `README.md` and three lines of config |
| 2 | [02-small-book](02-small-book) | Folders, a generated menu, search, a skin |
| 5 | [05-linked-notes](05-linked-notes) | Links between notes, "Linked from", the link graph, a bibliography |

More are planned: rich pages, two languages, a course, an API handbook, a private course.

## Try one

```bash
npx github:helex-solutions/mdbook dev --project 01-one-page
```

Example 5 uses `links:` and `bibliography:`, which are not in a released version yet.

## License

MIT — copy any example as the start of your own site.
