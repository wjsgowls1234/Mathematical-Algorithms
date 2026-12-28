# Signal and Image Processing in MATLAB

Coursework from my exchange semester at Savonia University of Applied Sciences, Finland (Autumn 2025). The assignments start with basic signals and the Z-transform, then move on to noise removal, edge detection, exposure correction, and pretrained deep learning models.

<br>

| Assignment | Topic | Methods |
|---|---|---|
| [Ass1](Ass1/README.md) | From analog to digital signals | Sampling, quantization, encoding |
| Ass2 ([continuous](Ass2/Continuous/README.md), [discrete](Ass2/Discrete/README.md)) | Basic signals | Impulse, step, ramp, exponential, signum, sinc |
| [Ass3](Ass3/README.md) | Z-transform | Symbolic transform, pole-zero plot, frequency response |
| [Ass4](Ass4/Noise%20and%20Filtering.md) | Comparing noise filters | Mean, Gaussian and median filters, MSE |
| [Ass5](Ass5/Edge%20Detection%20and%20Segmentation.md) | Edge detection and segmentation | Sobel, Prewitt, Canny, LoG, Otsu |
| [Ass6](Ass6/Integrated%20Image%20Processing.md) | Correcting an overexposed photo | Median filter, CLAHE, gamma correction, low-pass filter |
| [Ass7](Ass7/Traditional%26AIGaussianFilters.md) | Traditional vs. deep learning denoising | Wiener, DnCNN |
| [Ass8](Ass8/HybridProjectTraditional%2BAI.md) | Color segmentation before classification | K-Means, SqueezeNet |
| [Ass10](Ass10/Low-Light%20Image%20Enhancement%20with%20a%20Pretrained%20SID%20Model.md) | Low-light image enhancement | Pretrained SID model |

Each link opens the full write-up with step-by-step results.

<br>

## Ass1. Sampling

| 1000 Hz | 200 Hz |
|:---:|:---:|
| ![1000 Hz](Ass1/01.%201000%20Hz/Sampled%20Signal.png) | ![200 Hz](Ass1/02.%20200%20Hz/Sampled%20Signal.png) |

A 100 Hz sine wave sampled at two rates. At 200 Hz every sample falls on a zero crossing and the signal disappears.

<br>

## Ass3. Z-transform

| Pole-zero plot | Magnitude response |
|:---:|:---:|
| ![Pole-zero plot](Ass3/images/A5_1.png) | ![Magnitude response](Ass3/images/A5_2.png) |

The magnitude response peaks near the angle of the poles.

<br>

## Ass4. Noise filters

![Mean and median filters](Ass4/results/L4_2.png)

Top: salt-and-pepper noise. Bottom: Gaussian noise. The mean filter is on the left and the median filter on the right. The median filter removed salt-and-pepper noise much more cleanly.

<br>

## Ass5. Edge detection and segmentation

| Canny | LoG | Labeled regions |
|:---:|:---:|:---:|
| ![Canny](Ass5/results/L5_2.png) | ![LoG](Ass5/results/L5_3.png) | ![Labeled regions](Ass5/results/L5_5.png) |

Canny gave the thinnest and cleanest edges. LoG picked up finer contours, but also more unwanted lines.

<br>

## Ass6. Overexposure correction

| Attempt | Method | Result |
|:---:|---|---|
| 1 | Global contrast adjustment | The sky became even brighter |
| 2 | Global gamma correction (1.6) | The sky got darker, but so did the person |
| 3 | CLAHE + mild gamma (1.2) | Cloud detail came back and the person stayed visible |

Result images for each step are in the [Ass6 write-up](Ass6/Integrated%20Image%20Processing.md).

<br>

## Ass7. Wiener filter vs. DnCNN

| Original | Noisy | Wiener | DnCNN |
|:---:|:---:|:---:|:---:|
| ![Original](Ass7/results/L7_1.png) | ![Noisy](Ass7/results/L7_2.png) | ![Wiener](Ass7/results/L7_3.png) | ![DnCNN](Ass7/results/L7_4.png) |

The Wiener filter blurred the edges slightly while removing noise. DnCNN kept them sharper.

<br>

## Ass8. Segmentation and classification

| Original | K-Means mask | Isolated region |
|:---:|:---:|:---:|
| ![Original](Ass8/results/L8_1.png) | ![Mask](Ass8/results/L8_2.png) | ![Isolated region](Ass8/results/L8_3.png) |

The background was removed by color before the image was passed to SqueezeNet. Because the mask relies on color alone, the green peppers and garlic were removed along with the background.

<br>

## Ass10. Low-light enhancement

| Brightness × 0.03 | Brightness × 0.9 | Less noise, sharpening and contrast adjustment |
|:---:|:---:|:---:|
| ![0.03](Ass10/results/L10_1_3.png) | ![0.9](Ass10/results/L10_2_3.png) | ![Post-processed](Ass10/results/L10_5_3.png) |

These are outputs of the pretrained SID model. At × 0.03 it could not recover the shapes, while at × 0.9 the text was readable. The input was a grayscale image copied into four channels instead of real RAW data, so the original colors are not restored.

Code: MATLAB scripts are included for Ass1 to Ass4 and Ass10. For the other assignments, parts of the code are in the write-ups.
