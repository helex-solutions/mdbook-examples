This site is built from an **Owliki wiki export**: a `space.json` naming the space, a `pages.json` with the page tree, one Markdown file per page and an `attachments/` folder. mdbook reads the export as it is, so a wiki space becomes a static site without changing a page.

- [Basic Markdown syntax *Headings, styles, callouts, tabs, lists, tables, footnotes*](page:basic-markdown-syntax)
- [Advanced Markdown syntax *Links between pages, includes, diagrams, card grids*](page:extended-markdown-syntax)
{.links-list}

Each example on those pages is followed by a fold with the Markdown that made it.

In this export:

| File | Holds |
|------|-------|
| `source/space.json` | the space's code, name and description |
| `source/pages.json` | the page tree: names, slugs, tags, the attachments folder of a page |
| `source/pages/<slug>.md` | a page's Markdown |
| `source/attachments/<id>/` | the files a page shows, written `files/<id>/<name>` |

The first page of the tree is the home page. In a wiki, a single newline is a line break; mdbook keeps that rule for Owliki pages.
