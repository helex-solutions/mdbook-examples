# Signals, a private course

A course behind sign-in. Students read the lessons, ask under them and say whether a page
helped; teachers also see the staff notes, answer everything and read the feedback.

- [[Entry survey]] — a FHIR Questionnaire as a form; the response is stored per reader
- [[Sampling]]
- [[Aliasing]] — ends in a graded check: two attempts, the answers stay on the server
- [[My results]] — what the server has recorded for the reader
- [[Marking guide]] — teachers only: everyone's results, and a lesson section embedded

## Trying it on your own machine

Comments, feedback, survey responses and results are kept by the server, so this example needs `mdbook serve`, and
`serve` needs to know who the reader is. In production a gateway signs readers in and
passes their name on. For a trial, `dev-gateway.mjs` plays that part:

```bash
mdbook build --project . && mdbook serve --project . --port 5189
```

```bash
node dev-gateway.mjs
```

Then open <http://localhost:5190> as the student *ann*, <http://localhost:5191> as the
student *ben*, and <http://localhost:5192> as the teacher *tamm*.

Change `mode:` under `comments` in `.mdbook/config.yml` to `private` or `moderated`,
restart `serve`, and compare what each of the three sees.

Fill in the entry survey and take the graded check on the Aliasing page as *ann*, then
open the Marking guide as *tamm*: both results are in the table, with a CSV download.
The answer key of the graded check is not in the page ann receives — look at its source.

`dev-gateway.mjs` lets anyone who reaches it be anyone. It is for a trial on your own
machine and nothing else.
