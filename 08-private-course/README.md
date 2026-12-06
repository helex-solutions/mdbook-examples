# Signals, a private course

A course behind sign-in. Students read the lessons, ask under them and say whether a page
helped; teachers also see the staff notes, answer everything and read the feedback.

- [[Sampling]]
- [[Aliasing]]
- [[Marking guide]] — teachers only

## Trying it on your own machine

Comments and feedback are kept by the server, so this example needs `mdbook serve`, and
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

`dev-gateway.mjs` lets anyone who reaches it be anyone. It is for a trial on your own
machine and nothing else.
