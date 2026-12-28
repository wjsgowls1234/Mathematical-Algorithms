# week3-Z-transform

This repository contains MATLAB code that explores the fundamental concepts and key properties of the **Z-transform**. Each task demonstrates how the Z-transform is used to analyze and understand digital signal processing systems.

---

## 📘 Task Analysis and Results

### **A1: Finite Sequences**
- **Objective**: Confirm that the Z-transform of a finite sequence is represented as a polynomial.  
- **Results**: Using MATLAB's symbolic tools, we verified that the Z-transform of a given sequence matches manual calculations. Finite sequences converge over the entire Z-plane, so no specific Region of Convergence (ROC) is needed.

---

### **A2: Infinite Sequences & ROC**
- **Objective**: Understand the Z-transform formula and the importance of the Region of Convergence (ROC) for infinite sequences.  
- **Results**:  
  - For a right-sided sequence like \(x[n] = a^n u[n]\), the ROC is the area outside the pole (\(|z| > |a|\)).  
  - For a left-sided sequence, the ROC is inside the pole.  
  - The ROC is crucial for determining convergence, stability, and causality.

---

### **A3: Z-transform Properties**
- **Objective**: Apply the linearity and time-shift properties of the Z-transform to simplify complex signals.  
- **Results**:  
  - Verified that \( Z\{2x_1[n] - 3x_2[n]\} = 2Z\{x_1[n]\} - 3Z\{x_2[n]\} \).  
  - Verified the time-shift property: \( Z\{x_1[n-3]\} = z^{-3} Z\{x_1[n]\} \).  
  - These properties are essential for simplifying signal processing problems.



### **A4: Inverse Z-transform**
- **Objective**: Find the original time-domain signal \(x[n]\) from a given \(X(z)\).  
- **Results**:  
  - Using MATLAB's `iztrans` function, we performed the inverse transform.  
  - The **poles** and **ROC** determine whether the signal is right-sided, left-sided, or two-sided.

![A5_1](images/A5_1.png)
![A5_2](images/A5_2.png)
### **A5: Frequency Response & Filter Analysis**
- **Objective**: Analyze how poles and zeros on the Z-plane affect a filter's frequency response.  
- **Results**:  
  - The `zplane` plot showed the pole-zero locations.  
  - Using `freqz`, we plotted magnitude and phase responses.  
  - Frequencies near poles were amplified, while those near zeros were attenuated.  
  - This confirmed that the filter passes certain bands while blocking others.
