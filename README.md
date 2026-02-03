# RF Communication – Lecture 2 MATLAB Assignments

**Student:** Mahir Chowdhury  
**Student ID:** IT24SP  
**Course:** Wireless and Radio Tech. (IT–IoT BSc)  
**Lecture:** 2 – Signals, Filtering, Modulation

## Contents
- **A1:** Time domain + frequency domain (FFT) analysis of a multi-tone signal
- **A2:** Filtering to isolate desired frequency components
- **A3:** Basic modulation (frequency translation idea)

## How to run
Open MATLAB, go to the assignment folder, and run the `.m` file.

## Notes
All plots can be exported as PNG using `exportgraphics`.

---

### Assignment A1 (20 points) — Time Domain + Frequency Components (FFT)
- Plot time domain (first 10 ms)
- Plot frequency domain magnitude (FFT) and show peaks at 500, 600, 700, 800 Hz
- Save figures as **A1_time.png** and **A1_spectrum.png**

### Assignment A2 (30 points) — Filtering to Extract Components
- From the same multi-tone signal, extract:
  - 500 Hz only (LPF)
  - 800 Hz only (HPF)
  - 600 Hz only (BPF)
  - 700 & 800 Hz (HPF or BPF)
- Save **A2_before.png** (spectrum before) and **A2_after.png** (a 2×2 subplot figure showing the four “after” spectra).

### Assignment A3 (30 points) — Modulation (Frequency Translation)
- Baseband: 100 Hz sine
- Carrier: 2000 Hz cosine
- Modulate with multiplication
- Save **A3_baseband.png** (time + spectrum) and **A3_passband.png** (time + spectrum)

---

### Moodle submission (copy/paste)
Submit only your GitHub repository URL. Example:

https://github.com/<username>/rf-lecture2-matlab/lecture2-matlab
