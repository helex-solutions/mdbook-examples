---
prerequisites: [Methods]
---

# Status codes

The first digit of the status tells who has to act next.

| Range | Meaning |
|---|---|
| `2xx` | done |
| `3xx` | look elsewhere |
| `4xx` | the request is wrong; change it before sending again |
| `5xx` | the server failed; the same request may work later |

## Check yourself

```quiz
? A form is sent without a required field. Which status fits best?
- `200`
+ `400`
  > The request itself is wrong, so repeating it unchanged cannot help.
- `500`
  > `5xx` says the server failed, and here it worked as designed.

? When x > 5 requests arrive per second the server answers `429`. Who should act?
+ The client: slow down
- The server operator
```

Back to [methods](methods.md).
