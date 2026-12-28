# Assignment 2. Continuous-Time Signals

`CTS.m` generates and plots six basic continuous-time signals.

| Signal | Definition in the code |
|---|---|
| Unit impulse | 1 at `t = 0`, 0 elsewhere |
| Unit step | 1 for `t ≥ 0`, 0 for `t < 0` |
| Unit ramp | `t` for `t ≥ 0`, 0 for `t < 0` |
| Exponential | `exp(-0.5t)` |
| Signum | -1, 0 or 1, depending on the sign of `t` |
| Sinc | `sin(t) / t`, set to 1 at `t = 0` |

![Impulse, step, ramp, exponential and signum](image/CTS_1.png)

![Sinc](image/CTS_2.png)

The impulse is drawn as a single sample with height 1, which only approximates the ideal impulse.
