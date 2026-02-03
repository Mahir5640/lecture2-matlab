# Short Answers (Lecture-2)

## Q1
The time domain shows how a signal varies over time (waveform shape, amplitude, timing), whereas the frequency domain (via FFT) shows which frequency components are present and their strengths. Time plots are best for transient behavior and timing; frequency plots reveal tones, harmonics, noise, and bandwidth. RF systems rely on frequency-domain analysis because components such as filters, mixers, and antennas are frequency-selective.

## Q2
Filtering lets the receiver keep only the desired band while rejecting out-of-band noise and interferers, improving SNR and preventing overload or desensitization of later stages. Proper channel filtering isolates the wanted signal prior to amplification and demodulation, enabling stable and accurate recovery of information in crowded spectrum environments.

## Q3
Modulation translates a low-frequency baseband signal to a higher-frequency carrier so it can be efficiently radiated by antennas, travel longer distances, and share spectrum through multiplexing. Carrier translation also enables practical antenna sizes, regulatory channelization, and more robust transmission against low-frequency interference.

## Q4
The low-pass filter (LPF) for the 500 Hz component is easiest: placing the cutoff between 500–600 Hz naturally preserves the lowest tone and suppresses higher ones. HPF/BPF designs require tighter cutoff placement to avoid leakage from adjacent tones, making them slightly more sensitive to parameter choices.

## Q5
After multiplying the 100 Hz baseband by the 2000 Hz carrier (DSB-SC), new components appear at fc − fm and fc + fm, i.e., approximately 1900 Hz and 2100 Hz. These are the lower and upper sidebands; the baseband energy is translated around the carrier into passband for transmission.
