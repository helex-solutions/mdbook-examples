# Searching

Search parameters go in the query string. This asks for one patient and only the name:

```http run
GET https://hapi.fhir.org/baseR4/Patient?_count=1&_elements=name
Accept: application/fhir+json
```

See [Reading a resource](read.md) for single resources.
