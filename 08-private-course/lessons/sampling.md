---
aliases: [Nyquist, sampling theorem]
---
# Sampling

A signal that contains no frequency above $f_{max}$ is fully described by samples taken
at a rate $f_s$, provided that

$$
f_s > 2 f_{max}
$$

Half the sampling rate, $f_s / 2$, is called the Nyquist frequency. What happens above
it is the subject of [[Aliasing]].

The samples of $x(t)$ are $x[n] = x(n T)$ with $T = 1 / f_s$.

## Check yourself

```quiz
? Audio is sampled at 48 kHz. What is the highest frequency it can carry?
- 48 kHz
+ 24 kHz
  > Half the sampling rate.
- 96 kHz
```
