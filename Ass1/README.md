# Assignment 1. From Analog to Digital Signals

A 100 Hz sine wave is sampled, quantized and converted into a bitstream. The sampling rate and the number of bits were changed one at a time to compare the results.

| Script | Sampling rate | Bits |
|---|:---:|:---:|
| `01. 1000 Hz/project1.m` | 1000 Hz | 4 |
| `02. 200 Hz/project2.m` | 200 Hz | 4 |
| `03. 100 Hz/project3.m` | 100 Hz | 4 |
| `04. 8 bits/project4.m` | 1000 Hz | 8 |
| `05. 16 bits/project5.m` | 1000 Hz | 16 |
| `06. 64 bits/project6.m` | 1000 Hz | 64 |

## Sampling rate

| Original | 1000 Hz | 200 Hz | 100 Hz |
|:---:|:---:|:---:|:---:|
| ![Original](01.%201000%20Hz/Analog%20Signal%20%28Sine%20Wave%29.png) | ![1000 Hz](01.%201000%20Hz/Sampled%20Signal.png) | ![200 Hz](02.%20200%20Hz/Sampled%20Signal.png) | ![100 Hz](03.%20100%20Hz/Sampled%20Signal.png) |

At 1000 Hz the shape of the sine wave is clear. At 200 Hz and 100 Hz every sample falls where the wave crosses zero, so the signal disappears. The values left on the axis (around 10⁻¹⁶) are only rounding errors. A rate of exactly twice the signal frequency is therefore not enough here.

## Number of bits

| 4 bits | 8 bits | 16 bits |
|:---:|:---:|:---:|
| ![4 bits](01.%201000%20Hz/Quantized%20Signal%20%284-bits%29.png) | ![8 bits](04.%208%20bits/Quantized%20Signal%20%288-bits%29.png) | ![16 bits](05.%2016%20bits/Quantized%20Signal%20%2816-bits%29.png) |

With 4 bits some samples shift slightly from their original values. From 8 bits on, the difference is not visible in the plot.
