# Idempotence

An operation is idempotent when doing it twice leaves the same state as doing it once.
It matters for retries: a client that got no answer can safely repeat a PUT, not a POST.
See [HTTP methods](http-methods.md).

The term is defined in the HTTP specification [@rfc9110].

## References

Hand-written section that the page already had.
