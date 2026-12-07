# Two languages

The same site in English and Lithuanian. English, the default, is served at `/`; each
other language lives in a folder named by its code with its own `SUMMARY.md`, and is
served under `/lt/`.

Use the language switcher in the top bar to move between them. A page and its translation
do not need the same file name: [the guide](guide/start.md) is `gidas/pradzia.md` in
Lithuanian.

Each Lithuanian page says which page it translates, in its frontmatter:

```yaml
translationOf: ../../guide/start.md
```

so the switcher takes you from one to the other. A page that has no translation takes you to
the nearest page that has one, here the language's home, with a note saying so.
