# Recipe: sign-in with an identity provider

Examples 8 and 10 trust the headers of a gateway in front of them. This recipe signs readers in
the way a real site does: `mdbook serve` sends them to an identity provider, here
[Keycloak](https://www.keycloak.org), exchanges the code it gets back (OpenID Connect with PKCE),
and keeps the session in a signed cookie. No token reaches the browser.

Nothing here needs a password or a key from outside: the realm, its client and two readers are in
`keycloak/realm-docs.json`, imported when Keycloak starts. Run it with Docker:

```bash
docker compose up
```

Keycloak takes half a minute or so. Then open <http://localhost:8080/staff/>, a page for teachers
only, and sign in:

| User | Password | Role | The staff page |
|---|---|---|---|
| ann | ann | none | *Access denied* (403) |
| tamm | tamm | `teacher` | opens |

To switch readers, use *Sign in as someone else*; Keycloak asks once more whether to log out.

What the site needs is in `site/.mdbook/config.yml`:

```yaml
auth:
  issuer: http://localhost:8180/realms/docs
  clientId: site
  access: public
  rules:
    - path: staff/**
      access: [teacher]
```

What Keycloak needs, as the realm file sets it up:

- a **public client** (`site`) with PKCE, whose redirect URI is the site's `/auth/callback`;
- the **roles in a claim**: the client role `teacher`, put into a `roles` claim by a mapper.
  `roles` is the claim mdbook reads unless `auth.roleClaims` names another.

One thing is specific to running both on one machine. The issuer address has to be the same for
the browser and for mdbook, which fetches Keycloak's discovery document and exchanges the code
from inside its container. `compose.yml` therefore runs mdbook in Keycloak's network namespace, so
`localhost:8180` is Keycloak for both. On a server, both have a real host name and this goes away.

Without `AUTH_SESSION_SECRET`, sessions are signed with a key made at start, so a restart signs
everyone out; a server sets it. The admin console is at <http://localhost:8180/admin>
(admin / admin, for this local copy only).

The [Keycloak guide](https://github.com/helex-solutions/mdbook/blob/main/docs/keycloak.md) covers
a realm on a server, signing in with Google or GitHub, and roles for readers who arrive with none.
