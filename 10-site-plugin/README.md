# Signal notes

Short notes on sampling, with a glossary that is not written by hand. A plugin kept in
this site's own repository, in `.mdbook/plugins/glossary/`, adds three pages when the site
is built:

- **Glossary** — from `data/terms.yml`
- **Every page** — the pages anyone may read; the teachers' pages are left out
- **Terms to review** — under `staff/`, so only teachers can open it

It also turns `{{term:Name}}` into a link to the term, as in {{term:Sampling rate}}, and puts
a link to the glossary in the top bar.

## Trying the access rules

The answer key, its chart and the review page are for teachers. To see that, serve the site
behind the stand-in gateway, which signs nobody in and names a reader per port:

```bash
mdbook build --project . && mdbook serve --project . --port 5189
```

```bash
node dev-gateway.mjs
```

Open <http://localhost:5190> as the student *ann* and <http://localhost:5192> as the teacher
*tamm*. `mdbook serve` reads the plugin from `.mdbook/plugins/` at start, so deploy that
folder with the config wherever the server runs.

`dev-gateway.mjs` lets anyone who reaches it be anyone. Use it on your own machine only.
