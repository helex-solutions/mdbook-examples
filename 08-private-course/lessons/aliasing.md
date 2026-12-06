# Aliasing

A tone above the Nyquist frequency does not disappear when it is sampled: it comes back
as a lower one. A tone at $f$ sampled at $f_s$ appears at

$$
f_a = \left| f - f_s \cdot \operatorname{round}\!\left( \frac{f}{f_s} \right) \right|
$$

So at $f_s = 48$ kHz a 30 kHz tone is heard at 18 kHz. The cure is a low-pass filter
before the sampler; see [[Sampling#Check yourself|the question in the first lesson]].

## Graded check

Two attempts; the better one counts. The answers are checked on the course server —
this page does not contain them.

```quiz graded title="Aliasing check"
? A 30 kHz tone is sampled at 48 kHz. At what frequency does it appear?
- 30 kHz
+ 18 kHz
- 6 kHz
? Which of these prevent aliasing?
+ A low-pass filter before the sampler
+ A higher sampling rate
- A low-pass filter after the sampler
```

