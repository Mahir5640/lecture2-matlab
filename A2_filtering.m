% A2: Filtering a multi-tone signal (beginner version)
% Student: Mahir Chowdhury
% Student ID: IT24SP

clear; close all; clc;

%% 1) Create time vector
Fs = 10000;
T  = 0.2;   % longer duration -> better frequency resolution
t  = 0:1/Fs:T-1/Fs;

%% 2) Create Vin(t)
Vin = 10*sin(2*pi*500*t) ...
    + 5*sin(2*pi*600*t) ...
    + 3*sin(2*pi*700*t) ...
    + 5*sin(2*pi*800*t);

%% 3) FFT BEFORE filtering
N = length(Vin);
X = fft(Vin);
f = (0:N-1)*(Fs/N);

halfN = floor(N/2);
f_half = f(1:halfN);
mag_before = abs(X(1:halfN));

figure('Color','w');
plot(f_half, mag_before, 'LineWidth', 1.2);
grid on;
xlabel('Frequency [Hz]');
ylabel('Magnitude');
title('A2: Spectrum BEFORE filtering');
xlim([0 1200]);
exportgraphics(gcf, 'A2_before.png', 'Resolution', 200);

%% 4) Case 1: ~500 Hz using LPF (cutoff between 500 and 600)
cutoff1 = 550;                      % Hz
y500 = lowpass(Vin, cutoff1, Fs);   % LPF
X500 = fft(y500);
mag_500 = abs(X500(1:halfN));

%% 5) Case 2: ~800 Hz using HPF (cutoff between 700 and 800)
cutoff2 = 750;                       % Hz
y800 = highpass(Vin, cutoff2, Fs);   % HPF
X800 = fft(y800);
mag_800 = abs(X800(1:halfN));

%% 6) Case 3: ~600 Hz using BPF (between 500 and 700)
bp1 = 550; bp2 = 650;                 % Hz
y600 = bandpass(Vin, [bp1 bp2], Fs);  % BPF
X600 = fft(y600);
mag_600 = abs(X600(1:halfN));

%% 7) Case 4: ~700 & ~800 using HPF (cutoff between 600 and 700)
cutoff3 = 650;                         % Hz
y700_800 = highpass(Vin, cutoff3, Fs);
X78 = fft(y700_800);
mag_78 = abs(X78(1:halfN));

%% 8) AFTER figure (2x2)
figure('Color','w');
tiledlayout(2,2, 'TileSpacing','compact', 'Padding','compact');

nexttile;
plot(f_half, mag_500, 'LineWidth', 1.2);
grid on; xlim([0 1200]);
title('AFTER LPF (target ~500 Hz)');
xlabel('Frequency [Hz]'); ylabel('Magnitude');

nexttile;
plot(f_half, mag_800, 'LineWidth', 1.2);
grid on; xlim([0 1200]);
title('AFTER HPF (target ~800 Hz)');
xlabel('Frequency [Hz]'); ylabel('Magnitude');

nexttile;
plot(f_half, mag_600, 'LineWidth', 1.2);
grid on; xlim([0 1200]);
title('AFTER BPF (target ~600 Hz)');
xlabel('Frequency [Hz]'); ylabel('Magnitude');

nexttile;
plot(f_half, mag_78, 'LineWidth', 1.2);
grid on; xlim([0 1200]);
title('AFTER HPF (target ~700 & ~800 Hz)');
xlabel('Frequency [Hz]'); ylabel('Magnitude');

sgtitle('A2: Spectra AFTER Filtering');
exportgraphics(gcf, 'A2_after.png', 'Resolution', 200);

% Note: lowpass/highpass/bandpass are available in Signal Processing Toolbox.
