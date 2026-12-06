# Rich pages

What a page can hold besides paragraphs. Every page here is plain Markdown; open its
source next to the rendered page to see how it is written.

- ### Callouts and folds
  Notes, warnings, collapsible sections, footnotes and highlights.
  [Open](text/callouts.md){.button}
- ### Tabs, lists and tables
  Tabs without JavaScript, link lists, merged table cells.
  [Open](text/tabs-and-tables.md){.button}
- ### Code and diagrams
  Highlighted code that names its file, and Mermaid diagrams.
  [Open](code/diagrams.md){.button} [Mermaid](https://mermaid.js.org){.button .secondary}
{.card-grid}

The menu comes from `SUMMARY.md`, written in mdBook's dialect: a `#` line opens
a group, and `[Start](README.md)` alone on a line sits above them. A PDF in the folder is a
page too (`source.pdf: true`). Drafts and templates stay out of the site
(`source.exclude`).
