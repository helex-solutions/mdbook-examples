# A live FHIR server

The pages before this one call an echo service. This one calls a real server: the public
[HAPI FHIR](https://hapi.fhir.org) R4 test server, described by a second, small OpenAPI
document, `api/fhir.yaml`.

Open an operation, fill in the fields and press **Send**. The request goes from your browser
straight to `hapi.fhir.org`, and the server's real answer comes back under it. The data on
the server is made up and shared, so a search may find different patients each time.

Something to try in each one:

| Operation | Fill in | You get |
|---|---|---|
| `GET /metadata` | `_summary`: `true` | the server's description, without the long parts |
| `GET /Patient` | `family`: `Smith`, `_count`: `2` | a page of two patients |
| `POST /Patient/$validate` | the body below | the record checked; nothing is stored |
| `GET /ValueSet/$expand` | `url`: `http://hl7.org/fhir/ValueSet/administrative-gender` | the four gender codes |
| `GET /CodeSystem/$lookup` | `system`: `http://hl7.org/fhir/administrative-gender`, `code`: `female` | the code's display name |

A body for `$validate`. Change `"female"` to `"woman"` and send it again: the answer is
400, with the mistake named.

```json
{ "resourceType": "Patient", "name": [{ "family": "Tamm", "given": ["Mari"] }], "gender": "female" }
```

{% openapi src="fhir" %}
