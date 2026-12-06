---
prerequisites: ["[[overview]]"]
---

# Methods

A request names a **method**: what the client wants done with the resource.

| Method | Meaning | Safe | Idempotent |
|---|---|---|---|
| `GET` | read | yes | yes |
| `HEAD` | read the headers only | yes | yes |
| `PUT` | replace | no | yes |
| `DELETE` | remove | no | yes |
| `POST` | create, or anything else | no | no |
| `PATCH` | change a part | no | not always |

*Safe* means the request changes nothing. *Idempotent* means sending it twice leaves the
same state as sending it once.

## Check yourself

```quiz title="Methods"
? Which method replaces a resource and may be repeated without harm?
- `POST`
  > `POST` creates: sending it twice may create two resources.
+ `PUT`
  > Right: the second `PUT` writes the same state again.
- `PATCH`
  > A `PATCH` such as "add 1 to the counter" gives a new result each time.

? Which of these are *safe* methods?
> A safe method only reads.
+ `GET`
+ `HEAD`
- `DELETE`
  > `DELETE` is idempotent, yet it changes the server.

? A client sends the same `DELETE` twice. What should it expect?
- Two resources are removed
+ The same end state: the resource is gone
  > The second answer may be `404`, but the state is the same.
- An error that must be reported to the user
```

Next: [status codes](status-codes.md).
