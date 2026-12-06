---
sidebarTitle: Code
icon: code
---

# Code and diagrams

## A fence that names its file

Write the path, and the lines, where the language would go. The code is highlighted by
the file's extension and the path is shown above it.

```12:16:src/server/routes.mjs
export function routes(app) {
  app.get('/health', (req, res) => res.json({ ok: true }))
  app.get('/pages/:id', readPage)
  app.post('/pages', writePage)
}
```

## A Mermaid diagram

```mermaid
flowchart LR
  A[Markdown] --> B[mdbook build]
  B --> C[Static site]
  C --> D[Any web host]
```

```mermaid
sequenceDiagram
  Reader->>Site: GET /guide/
  Site-->>Reader: HTML, already rendered
```
