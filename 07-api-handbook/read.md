# Reading a resource

A FHIR server describes itself at `/metadata`. Ask for the summary:

```http run
GET https://hapi.fhir.org/baseR4/metadata?_summary=true
Accept: application/fhir+json
```

The same block without `run` is an ordinary code sample:

```http
GET https://hapi.fhir.org/baseR4/metadata?_summary=true
Accept: application/fhir+json
```

A request for something that does not exist shows the error status:

```http run
GET https://hapi.fhir.org/baseR4/Patient/this-id-does-not-exist
Accept: application/fhir+json
```
