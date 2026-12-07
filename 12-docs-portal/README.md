# A docs portal

One site built from **two Owliki wiki exports**, the way a Confluence site holds several spaces.
`.mdbook/config.yml` lists them under `source.spaces`, each with the key it is mounted under:

- `spaces/handbook/`, in English and Lithuanian, is published at `/handbook/` and `/lt/handbook/`;
- `spaces/api/`, in English only, is published at `/api/`.

Each folder is an export as the wiki writes it (`space.json`, `pages.json`, `pages/`,
`attachments/`), unchanged. What the portal adds:

- **A home page,** generated, that lists the spaces, in each language that has one.
- **One menu per space.** The sidebar shows the space a page is in; the top bar switches spaces.
- **Links between spaces.** `page:clinic-api/overview` names a space by its code, and
  `page:api/appointments` by its mount; both resolve inside the portal.
- **Attachments kept apart.** Both wikis have an attachment 12. Each is published under its own
  mount, so neither replaces the other.

Access rules compose too: `auth.rules` in the portal's config match mounted paths (`api/**`), and
a space's own exported rules arrive scoped to its mount. Examples 8 and 10 show sign-in.

This file is not part of the site.
