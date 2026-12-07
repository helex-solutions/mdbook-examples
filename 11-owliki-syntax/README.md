# Owliki syntax

A site built from an **Owliki wiki export** instead of a folder of pages: `source/space.json`
names the space, `source/pages.json` holds the page tree, `source/pages/` the Markdown and
`source/attachments/` the files pages show. `.mdbook/config.yml` says where each is.

The two syntax pages are the Owliki tutorial's *Basic* and *Advanced Markdown syntax*,
adapted to stand alone: every example is followed by a fold with its Markdown.

Concept tables (`{{csc:}}`, `{{vsc:}}`) come from the `terminology` plugin, which fetches them
from the public server at tx.helex.dev while the site is built; readers never contact it. The
ids in the includes are that server's. A `{{def:}}` include is shown as a card naming the
definition.

PlantUML needs a server too, but the public one at plantuml.com asks for nothing, so
`diagrams.plantumlServer` names it and the diagrams are drawn. Each reader's browser fetches
them from there; a site that would rather not send its diagrams out names a server of its own.

This file is not part of the site: an Owliki site is made of the pages in `pages.json`.
