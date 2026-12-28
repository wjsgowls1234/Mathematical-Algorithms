# Assignment 2. Discrete-Time Signals

`DTS.m` generates and plots six basic discrete-time signals.

| Signal | Definition in the code |
|---|---|
| Unit impulse | 1 at `n = 0`, 0 elsewhere |
| Unit step | 1 for `n ≥ 0`, 0 for `n < 0` |
| Unit ramp | `n` for `n ≥ 0`, 0 for `n < 0` |
| Exponential | `0.8^n` |
| Signum | -1, 0 or 1, depending on the sign of `n` |
| Sinc | `sin(n) / n`, set to 1 at `n = 0` |

![Impulse, step, ramp, exponential and signum](image/DTS_1.png)

![Sinc](image/DTS_2.png)
