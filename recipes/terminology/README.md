# Recipe: terminology tables

An Owliki page can include the concepts of a FHIR code system or value set as a table. The
include names the resource by its id; the table is fetched from a FHIR terminology server **when
the site is built**, so readers never contact that server.

```
{{csc:triage-level; properties=code,display,definition; langs=en}}
{{vsc:urgent-triage; properties=code,display; langs=lt}}
```

`csc` reads `CodeSystem/<id>` (its concepts must be in the resource, `content: complete`); `vsc`
asks for `ValueSet/<id>/$expand`. `properties` names the columns, `langs` picks the language of
`display`, and `limit` caps the rows. Without a server, or if the server does not answer, the page
shows a card naming what would be included, which is what example 11 shows.

The server is one line in `site/.mdbook/config.yml`:

```yaml
tx-server: http://fhir:8080/fhir
```

Nothing here needs a password or a key. Run it with Docker:

```bash
docker compose up
```

`compose.yml` starts a local [HAPI FHIR](https://hapifhir.io) server, stores the two resources in
`fhir/` in it (`load.sh` puts `<Type>-<id>.json` at `<Type>/<id>`), then builds and serves the
site. HAPI takes a minute to start. Then open <http://localhost:8080>: the code system in English,
the urgent levels from the value set in Lithuanian. The server itself is at
<http://localhost:8090/fhir>.

HAPI's image ships with its search index switched off, and `$expand` needs it; the
`SPRING_APPLICATION_JSON` in `compose.yml` switches it on. A terminology server of your own may
need nothing of the kind.

Keep the include out of code blocks: it is replaced wherever it appears in the page, a code block
included, so this recipe shows the syntax here rather than on the page.
