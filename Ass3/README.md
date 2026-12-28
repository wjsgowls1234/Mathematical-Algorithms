# Assignment 3. Z-Transform

Five short tasks on the Z-transform, solved with MATLAB symbolic tools and filter functions.

| Task | Topic | Main functions |
|---|---|---|
| [A1](code/A1.m) | Finite sequences written as polynomials in `z⁻¹` | `syms`, `pretty` |
| [A2](code/A2.m) | Infinite sequence `aⁿu[n]`, which converges for `\|z\| > \|a\|` | `ztrans` |
| [A3](code/A3.m) | Linearity and time shift | `ztrans`, `subs` |
| [A4](code/A4.m) | Inverse Z-transform | `iztrans` |
| [A5](code/A5.m) | Pole-zero plot and frequency response of a filter | `zplane`, `freqz` |

`A3.m` uses the variables defined in `A2.m`, so run A2 first.

## A5. Poles, zeros and frequency response

The filter is `H(z) = (1 - 2.4z⁻¹ + 2.88z⁻²) / (1 - 0.8z⁻¹ + 0.64z⁻²)`.

![Pole-zero plot](images/A5_1.png)

![Magnitude response](images/A5_2.png)

The poles are inside the unit circle at an angle of about 0.33π, so the filter is stable. The magnitude response peaks near the same frequency. The zeros lie outside the unit circle, so no frequency is removed completely.
