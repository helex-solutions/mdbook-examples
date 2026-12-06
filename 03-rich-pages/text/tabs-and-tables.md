---
sidebarTitle: Tabs and tables
icon: table
---

# Tabs, lists and tables

## {.tabset}

### npm

```bash
npx github:helex-solutions/mdbook build
```

### Docker

```bash
docker run --rm -v "$PWD:/site" ghcr.io/helex-solutions/mdbook build
```

##

## Link lists

- [Callouts and folds](callouts.md) *Notes and warnings*
- [Code and diagrams](../code/diagrams.md) *Fences and Mermaid*
{.links-list}

## Grid lists

- Search is built in
- The menu is generated
- A skin is one line of config
{.grid-list .dense}

## Merged cells

`^^` joins a cell to the one above it, and an empty cell at the end of a row (`||`) joins it
to the one on its left.

| Feature    | Where              | Set in       |
|------------|--------------------|--------------|
| Search     | every page         | `search:`    |
| Links      | ^^                 | `links:`     |
| Skins      | the whole site     | `theme:`     |
| Plugins    | pages that use one | `plugins:`   |
| PDF export | an md2pdf server, named in `pdf:` ||
