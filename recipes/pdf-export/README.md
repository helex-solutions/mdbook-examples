# Recipe: PDF export

A **Download PDF** button on every page, which turns the page, the page with the pages under it,
or the whole site into one document. The PDF is made by
[md2pdf](https://github.com/helex-solutions/md2pdf), a second container, and is asked for by
`mdbook serve`; a site on a static host such as GitHub Pages has no server to ask, so there the
button hides itself.

Nothing here needs a password or a key. Run it with Docker:

```bash
docker compose up
```

Open <http://localhost:8080/guide/>, press **Download PDF**, and you get the section *Before you go*
as one document: a cover, contents, and the three pages numbered 1 to 3. The caret beside the
button offers the single page or the whole guide. *Weather* asks for a landscape page in its
frontmatter, which a download of that page alone honours.

What makes it work is one line in `site/.mdbook/config.yml`:

```yaml
pdf:
  server: http://md2pdf:18509
```

and the two services in `compose.yml`. md2pdf has no published port: only mdbook talks to it, so
on a site with sign-in a reader cannot export a page they could not open.

On Linux the `site` folder must be writable by uid 10001, the user the image builds as
(`sudo chown -R 10001 site`). Docker Desktop and Colima on a Mac need nothing.

The [mdbook README](https://github.com/helex-solutions/mdbook#pdf-export) has the rest: themes,
size limits, per-page layout, and a token for an md2pdf that others can reach.
