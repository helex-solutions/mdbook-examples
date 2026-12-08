# Clinic API

A reference built from one OpenAPI document, `api/clinic.yaml`.
The document is read when the site is built, so the pages are ordinary text: search
finds every operation, and the pages work without JavaScript.

The operation readers need first, on its own:

{% openapi src="clinic" operation="listPatients" collapsed="false" %}

Open an operation and use the console to send it. The Clinic API's server is an echo
service that answers every request with what it received.

[A live FHIR server](reference/fhir.md) shows the same console calling a real server, the
public HAPI FHIR R4 test server, from a second OpenAPI document.
