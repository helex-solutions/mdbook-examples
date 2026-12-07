# Idempotence

An operation is idempotent when doing it twice leaves the same state as doing it once.
Written as a formula, an operation $f$ is idempotent when, for every state $x$,

$$
f(f(x)) = f(x)
$$

It matters for retries: a client that got no answer can safely repeat a PUT, not a POST.
See [HTTP methods](http-methods.md).

The term is defined in the HTTP specification [@rfc9110].

## References

This page has its own References heading, so the list is placed under it.
