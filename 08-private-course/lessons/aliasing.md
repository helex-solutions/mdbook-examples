# Aliasing

A tone above the Nyquist frequency does not disappear when it is sampled: it comes back
as a lower one. A tone at $f$ sampled at $f_s$ appears at

$$
f_a = \left| f - f_s \cdot \operatorname{round}\!\left( \frac{f}{f_s} \right) \right|
$$

So at $f_s = 48$ kHz a 30 kHz tone is heard at 18 kHz. The cure is a low-pass filter
before the sampler; see [[Sampling#Check yourself|the question in the first lesson]].
