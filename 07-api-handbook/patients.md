# Working with patients

Each request below has a title, so it is shown as one row. Click a row to open it; the
titles are also listed under **On this page**.

## Find

```http run title="Search by family name"
GET https://hapi.fhir.org/baseR4/Patient?family=Smith&_count=2&_elements=name
Accept: application/fhir+json
```

```http run title="Count all patients"
GET https://hapi.fhir.org/baseR4/Patient?_summary=count
Accept: application/fhir+json
```

## Describe

```http run title="What the server supports" open
GET https://hapi.fhir.org/baseR4/metadata?_summary=true
Accept: application/fhir+json
```

```http run title="The Patient definition"
GET https://hapi.fhir.org/baseR4/StructureDefinition/Patient?_elements=name,url
Accept: application/fhir+json
```

## Check before you send

A request can carry a body: leave one blank line after the headers. This one asks the
server to check a patient record and report problems. It stores nothing.

```http run title="Validate a patient record"
POST https://hapi.fhir.org/baseR4/Patient/$validate
Content-Type: application/fhir+json
Accept: application/fhir+json

{
  "resourceType": "Patient",
  "name": [{ "family": "Tamm", "given": ["Mari"] }],
  "gender": "female",
  "birthDate": "1984-05-17"
}
```

The same check on a record with a mistake (`gender` must be one of four fixed words):

```http run title="Validate a record with a mistake"
POST https://hapi.fhir.org/baseR4/Patient/$validate
Content-Type: application/fhir+json
Accept: application/fhir+json

{
  "resourceType": "Patient",
  "gender": "woman"
}
```
