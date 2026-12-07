# Owliki syntax

A site built from an **Owliki wiki export** instead of a folder of pages: `source/space.json`
names the space, `source/pages.json` holds the page tree, `source/pages/` the Markdown and
`source/attachments/` the files pages show. `.mdbook/config.yml` says where each is.

The two syntax pages are the Owliki tutorial's *Basic* and *Advanced Markdown syntax*,
adapted to stand alone: every example is followed by a fold with its Markdown.

What needs a service of its own is left unconfigured here, so the site shows what a reader
gets without it: includes of terminology (`{{csc:}}`, `{{vsc:}}`, `{{def:}}`) appear as
cards naming what they include. Set `tx-server` in the config to turn them on.

PlantUML needs a server too, but the public one at plantuml.com asks for nothing, so
`diagrams.plantumlServer` names it and the diagrams are drawn. Each reader's browser fetches
them from there; a site that would rather not send its diagrams out names a server of its own.

This file is not part of the site: an Owliki site is made of the pages in `pages.json`.
