% A3: Basic modulation by multiplication (beginner version)
% Student: Mahir Chowdhury
% Student ID: IT24SP

clear; close all; clc;

%% 1) Time vector
Fs = 20000;
T  = 0.1;   % 100 ms
t  = 0:1/Fs:T-1/Fs;

%% 2) Baseband and carrier
fm = 100;                 % message frequency [Hz]
fc = 2000;                % carrier frequency [Hz]
m = sin(2*pi*fm*t);       % baseband (message)
c = cos(2*pi*fc*t);       % carrier

%% 3) Modulated signal (passband)
s = m .* c;               % DSB-SC

%% 4) FFT utilities
N = length(t);
f = (0:N-1)*(Fs/N);
halfN = floor(N/2);
f_half = f(1:halfN);

%% 5) A3_baseband.png (time + spectrum)
M = fft(m);
mag_m = abs(M(1:halfN));

figure('Color','w');
tiledlayout(2,1, 'TileSpacing','compact', 'Padding','compact');

nexttile;
plot(t*1000, m, 'LineWidth', 1.1);
grid on;
xlabel('Time [ms]'); ylabel('Amplitude');
title('A3: Baseband m(t)');

nexttile;
plot(f_half, mag_m, 'LineWidth', 1.1);
grid on; xlim([0 1000]);
xlabel('Frequency [Hz]'); ylabel('Magnitude');
title('A3: Spectrum of Baseband m(t)');

exportgraphics(gcf, 'A3_baseband.png', 'Resolution', 200);

%% 6) A3_passband.png (time zoom + spectrum)
S = fft(s);
mag_s = abs(S(1:halfN));
idx_zoom = (t <= 0.005);  % first 5 ms

figure('Color','w');
tiledlayout(2,1, 'TileSpacing','compact', 'Padding','compact');

nexttile;
plot(t(idx_zoom)*1000, s(idx_zoom), 'LineWidth', 1.1);
grid on;
xlabel('Time [ms]'); ylabel('Amplitude');
title('A3: Passband s(t) = m(t)\cdot cos(2\pi f_c t)');

nexttile;
plot(f_half, mag_s, 'LineWidth', 1.1);
grid on; xlim([0 5000]);
xlabel('Frequency [Hz]'); ylabel('Magnitude');
title('A3: Spectrum of Modulated Signal s(t)');

exportgraphics(gcf, 'A3_passband.png', 'Resolution', 200);

% Expected: peaks near fc - fm and fc + fm (≈ 1900 Hz and 2100 Hz).
