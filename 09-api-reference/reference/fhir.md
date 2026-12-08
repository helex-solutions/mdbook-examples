# A live FHIR server

The pages before this one call an echo service. This one calls a real server: the public
[HAPI FHIR](https://hapi.fhir.org) R4 test server, described by a second, small OpenAPI
document, `api/fhir.yaml`.

Open an operation and press **Send**. Each field starts with the example the document gives
for it, so the request is ready as it is; change any value first if you like. The request
goes from your browser straight to `hapi.fhir.org`, and the server's real answer comes back
under it. The data on the server is made up and shared, so a search may find different
patients each time.

In **Check a patient record**, change `"female"` to `"woman"` and send it again: the answer
is 400, with the mistake named.

{% openapi src="fhir" %}
