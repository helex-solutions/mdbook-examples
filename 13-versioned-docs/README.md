# Clinic app handbook

The handbook of a made-up clinic app, in two versions. **2.x** is current and is what you
are reading; **1.x** is kept for the clinics that have not upgraded. Pick one in the
**Version** list in the top bar.

## What to try

- On [Installing](install.md), switch to 1.x. Both versions have that page, so you stay on it.
- On [The waiting list](booking/waiting-list.md), switch to 1.x. That page is new in 2.x, so
  you land on the nearest page above it there: [Booking](booking/README.md).
- In 1.x, open *Printing a report* and switch back. 2.x dropped that page, so you land on
  [Reports](reports/README.md).
- Every 1.x page says which version it belongs to, with a link to the same page in 2.x.

## How it is set up

```yaml
versions:
  - name: v2              # this folder, served at the site's address
    label: 2.x (current)
  - name: v1              # a frozen copy, served under /v1/
    label: 1.x
    path: versions/v1
```

- `versions/v1` is a project of its own, with its own `SUMMARY.md` and
  `.mdbook/config.yml`. It is left out of 2.x's pages.
- `mdbook build` builds 2.x, then 1.x into `v1/` of the same output, and writes
  `versions.json`, which tells the switcher which pages each version has.
- From mdbook v1.16.1, 1.x pages are kept out of search engines (`noindex`, no
  `sitemap.xml`), so a search finds the current page.
- An older version is served as plain files, so it cannot use sign-in, PDF export or
  plugins that need `mdbook serve`.

To freeze the current pages as a version before the next one starts, copy them into
`versions/<name>/`, for example from a git tag:
`git archive v1.0 | tar -x -C versions/v1`.
