%% test signals
% Test script for all signal generation functions
clear; clc; close all;

% Time parameters
T = 1;          % Period for periodic signals
A = 1;          % Amplitude
t = linspace(-2*T, 2*T, 1000); % Time vector

% Test periodic signals
figure('Name', 'Periodic Signals', 'Position', [100 100 1200 800]);

subplot(2, 2, 1);
x_square = squareSignal(t, T, A);
plot(t, x_square, 'LineWidth', 1.5);
grid on;
title('Square Wave');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(2, 2, 2);
x_triangle = triangleSignal(t, T, A);
plot(t, x_triangle, 'LineWidth', 1.5);
grid on;
title('Triangle Wave');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(2, 2, 3);
x_sawtooth = sawtoothSignal(t, T, A);
plot(t, x_sawtooth, 'LineWidth', 1.5);
grid on;
title('Sawtooth Wave');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(2, 2, 4);
x_sine = sineSignal(t, T, A);
plot(t, x_sine, 'LineWidth', 1.5);
grid on;
title('Sine Wave');
xlabel('Time (s)');
ylabel('Amplitude');

% Test aperiodic signals
figure('Name', 'Aperiodic Signals', 'Position', [150 150 1000 400]);

subplot(1, 2, 1);
t_aperio = linspace(-5, 5, 1000);
width = 2;
x_rect = rectPulse(t_aperio, width, A);
plot(t_aperio, x_rect, 'LineWidth', 1.5);
grid on;
title('Rectangular Pulse');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(1, 2, 2);
sigma = 0.5;
x_gauss = gaussianPulse(t_aperio, sigma, A);
plot(t_aperio, x_gauss, 'LineWidth', 1.5);
grid on;
title('Gaussian Pulse');
xlabel('Time (s)');
ylabel('Amplitude');

disp('All signal generation functions tested successfully!');

%% %% Simple Custom Signal Test - Command Line Version
% Run this script to test custom signal generation

clear; clc; close all;

% Example 1: Your original piecewise periodic signal
disp('=== Example 1: Piecewise Periodic Signal ===');

T = 1;
A = 1.5;
t = linspace(0, 3*T, 1000);

expr1 = [...
    'x = zeros(size(tau));' newline ...
    'x(tau < T/3) = 1.6/(T/3) * tau(tau < T/3);' newline ...
    'x(tau >= T/3 & tau < 2*T/3) = -1;' newline ...
    'x(tau >= 2*T/3) = 0.8;'
];

x1 = customSignal(t, T, A, true, expr1);

figure(1);
plot(t, x1, 'LineWidth', 2);
grid on;
title('Example 1: Custom Piecewise Periodic Signal');
xlabel('Time (s)');
ylabel('Amplitude');

disp('Expression used:');
disp(expr1);
disp('✓ Signal generated successfully');
disp(' ');

% Example 2: Simple square wave (periodic)
disp('=== Example 2: Simple Square Wave ===');

expr2 = [...
    'x = zeros(size(tau));' newline ...
    'x(tau < T/2) = 1;' newline ...
    'x(tau >= T/2) = -1;'
];

x2 = customSignal(t, T, A, true, expr2);

figure(2);
plot(t, x2, 'LineWidth', 2);
grid on;
title('Example 2: Custom Square Wave');
xlabel('Time (s)');
ylabel('Amplitude');

disp('Expression used:');
disp(expr2);
disp('✓ Signal generated successfully');
disp(' ');

% Example 3: Triangular wave (periodic)
disp('=== Example 3: Triangular Wave ===');

expr3 = [...
    'x = zeros(size(tau));' newline ...
    'mask1 = tau < T/2;' newline ...
    'x(mask1) = (2/T) * tau(mask1);' newline ...
    'mask2 = tau >= T/2;' newline ...
    'x(mask2) = 2 - (2/T) * tau(mask2);'
];

x3 = customSignal(t, T, A, true, expr3);

figure(3);
plot(t, x3, 'LineWidth', 2);
grid on;
title('Example 3: Custom Triangular Wave');
xlabel('Time (s)');
ylabel('Amplitude');

disp('Expression used:');
disp(expr3);
disp('✓ Signal generated successfully');
disp(' ');

% Example 4: Gaussian pulse (aperiodic)
disp('=== Example 4: Gaussian Pulse (Aperiodic) ===');

t_aperio = linspace(-5, 5, 1000);
T_pulse = 2;

expr4 = [...
    'x = zeros(size(tau));' newline ...
    'mask = abs(tau) < 2*T;' newline ...
    'x(mask) = exp(-tau(mask).^2 / (T/2)^2);'
];

x4 = customSignal(t_aperio, T_pulse, A, false, expr4);

figure(4);
plot(t_aperio, x4, 'LineWidth', 2);
grid on;
title('Example 4: Custom Gaussian Pulse');
xlabel('Time (s)');
ylabel('Amplitude');

disp('Expression used:');
disp(expr4);
disp('✓ Signal generated successfully');
disp(' ');

% Example 5: Rectangular pulse (aperiodic)
disp('=== Example 5: Rectangular Pulse (Aperiodic) ===');

expr5 = [...
    'x = zeros(size(tau));' newline ...
    'x(abs(tau) <= T/2) = 1;'
];

x5 = customSignal(t_aperio, T_pulse, A, false, expr5);

figure(5);
plot(t_aperio, x5, 'LineWidth', 2);
grid on;
title('Example 5: Custom Rectangular Pulse');
xlabel('Time (s)');
ylabel('Amplitude');

disp('Expression used:');
disp(expr5);
disp('✓ Signal generated successfully');
disp(' ');

% Example 6: Sinusoidal (periodic) - simplest case
disp('=== Example 6: Sinusoidal (One-liner) ===');

expr6 = 'x = sin(2*pi*tau/T);';

x6 = customSignal(t, T, A, true, expr6);

figure(6);
plot(t, x6, 'LineWidth', 2);
grid on;
title('Example 6: Custom Sine Wave');
xlabel('Time (s)');
ylabel('Amplitude');

disp('Expression used:');
disp(expr6);
disp('✓ Signal generated successfully');
disp(' ');

% Summary
disp('========================================');
disp('All examples completed successfully!');
disp('========================================');
disp(' ');
disp('To create your own custom signal:');
disp('1. Define time vector: t = linspace(start, end, points);');
disp('2. Define expression string using tau and T');
disp('3. Call: x = customSignal_simple(t, T, A, isPeriodic, expr);');
disp(' ');
disp('Key variables in expression:');
disp('  - tau: time variable (within period for periodic, absolute for aperiodic)');
disp('  - T: period or pulse width parameter');
disp('  - x: output signal (define using tau and T)');

%% Test Script for fourierSeriesFFT Function
% This script tests the Fourier Series FFT function with various signals
% and compares output with the original implementation

clc; clearvars; close all;

% Test 1: Square Wave (Built-in MATLAB function)
disp('=== Test 1: Square Wave ===');

% Parameters
A = 5;              % Amplitude
f = 100;            % Frequency (Hz)
samples_per_period = 10000;   
fs = samples_per_period * f;  %  ADD THIS - Auto-scales with frequency
P = 30;             % Number of cycles
T = 1/f;            % Period
total_time = P * T; % Total time for P cycles
t = 0:1/fs:(total_time-1/fs); % Time vector

% Generate square wave
x = A * square(2*pi*f*t);

% Apply Fourier Series FFT
[freq, magnitude, phase, cleanedFFT, fftInfo] = fourierSeriesFFT(x, fs, f, P, 1);

% Plot results
figure('Name', 'Test 1: Square Wave', 'Position', [100 100 1000 800]);

% Time domain
subplot(3,1,1);
plot(t, x, 'LineWidth', 1.5);
grid on;
xlabel('Time (s)');
ylabel('Amplitude');
ylim([-10 10]);
xlim([0 total_time]);
title(['Square Wave (Time Domain), P = ', num2str(P)]);

% Magnitude spectrum
subplot(3,1,2);
stem(freq, magnitude, 'r', 'filled', 'LineWidth', 1.1);
xlim([0 20*f]);
grid on;
xlabel('Frequency (Hz)');
ylabel('|X(f)|');
title('FFT Magnitude Spectrum');

% Phase spectrum
subplot(3,1,3);
stem(freq, phase, 'b', 'filled', 'LineWidth', 1.1);
xlim([0 20*f]);
grid on;
xlabel('Frequency (Hz)');
ylabel('Phase (degrees)');
title('Phase Spectrum');

disp(['Number of harmonics detected: ', num2str(length(freq))]);
disp(['Fundamental frequency: ', num2str(f), ' Hz']);
disp(['Fundamental bin index: ', num2str(fftInfo.fundamentalBin)]);
disp(['Threshold value: ', num2str(fftInfo.threshold)]);
disp(' ');

% Test 2: Custom Piecewise Signal
disp('=== Test 2: Custom Piecewise Signal ===');

% Same parameters
A = 5;
f = 100;
samples_per_period = 10000; 
fs = samples_per_period * f;  %  ADD THIS - Auto-scales with f
P = 30;
T = 1/f;
total_time = P * T;
t = 0:1/fs:(total_time-1/fs);

% Generate custom signal (your original example)
tau = mod(t, T);
x2 = zeros(size(t));
x2(tau < T/3) = 1.6/(T/3) * tau(tau < T/3);
x2(tau >= T/3 & tau < 2*T/3) = -1;
x2(tau >= 2*T/3) = 0.8;
x2 = x2 * A;

% Apply Fourier Series FFT
[freq2, magnitude2, phase2, cleanedFFT2, fftInfo2] = fourierSeriesFFT(x2, fs, f, P, 1);

% Plot results
figure('Name', 'Test 2: Custom Piecewise Signal', 'Position', [150 150 1000 800]);

% Time domain
subplot(3,1,1);
plot(t, x2, 'LineWidth', 1.5);
grid on;
xlabel('Time (s)');
ylabel('Amplitude');
ylim([-10 10]);
xlim([0 total_time]);
title(['Custom Piecewise Signal (Time Domain), P = ', num2str(P)]);

% Magnitude spectrum
subplot(3,1,2);
stem(freq2, magnitude2, 'r', 'filled', 'LineWidth', 1.1);
xlim([0 20*f]);
grid on;
xlabel('Frequency (Hz)');
ylabel('|X(f)|');
title('FFT Magnitude Spectrum');

% Phase spectrum
subplot(3,1,3);
stem(freq2, phase2, 'b', 'filled', 'LineWidth', 1.1);
xlim([0 20*f]);
grid on;
xlabel('Frequency (Hz)');
ylabel('Phase (degrees)');
title('Phase Spectrum');

disp(['Number of harmonics detected: ', num2str(length(freq2))]);
disp(['Fundamental frequency: ', num2str(f), ' Hz']);
disp(['Fundamental bin index: ', num2str(fftInfo2.fundamentalBin)]);
disp(['Threshold value: ', num2str(fftInfo2.threshold)]);
disp(' ');



% Summary
disp('========================================');
disp('All tests completed successfully!');
disp('========================================');
disp(' ');
disp('Function outputs:');
disp('  - freq:       Frequency values for non-zero harmonics');
disp('  - magnitude:  |X(f)| magnitude spectrum');
disp('  - phase:      Phase spectrum in degrees');
disp('  - cleanedFFT: Full FFT with small values removed');
disp('  - fftInfo:    Structure with additional information');

%% Test Script for fourierTransformFFT Function

% Test: Rectangular and Gaussian Pulses
% Using fourierTransformFFT function (not v2)

clc; clearvars; close all;

% Setup Parameters
duration = 20;                    % Total time window (seconds)
N_samples = 200000;               % Number of samples
t = linspace(-duration/2, duration/2, N_samples);
fs = N_samples / duration;        % Sampling frequency
A = 5;                            % Amplitude

% Test 1: Rectangular Pulse
disp('=== Rectangular Pulse ===');

pulse_width = 1;                  % Pulse width in seconds

% Generate rectangular pulse
x_rect = zeros(size(t));
x_rect(abs(t) <= pulse_width/2) = A;

% Apply Fourier Transform
[freq_rect, mag_rect, phase_rect, ~, info_rect] = fourierTransformFFT(x_rect, fs, 0.01);

% Plot
figure('Name', 'Rectangular Pulse', 'Position', [100 100 1200 800]);

% Time domain
subplot(3,1,1);
plot(t, x_rect, 'LineWidth', 1.5);
grid on;
xlabel('Time (s)');
ylabel('Amplitude');
title(['Rectangular Pulse (Width = ', num2str(pulse_width), ' s)']);
xlim([-3 3]);

% Magnitude spectrum
subplot(3,1,2);
plot(freq_rect, mag_rect, 'r', 'LineWidth', 1.5);
grid on;
xlabel('Frequency (Hz)');
ylabel('|X(f)|');
title('Magnitude Spectrum (Sinc Function)');
xlim([0 10]);

% Phase spectrum
subplot(3,1,3);
plot(freq_rect, phase_rect, 'b', 'LineWidth', 1.5);
grid on;
xlabel('Frequency (Hz)');
ylabel('Phase (degrees)');
title('Phase Spectrum');
xlim([0 10]);

disp(['Original samples: ', num2str(info_rect.N)]);
disp(['FFT points: ', num2str(info_rect.N)]);
disp(['Frequency resolution: ', num2str(info_rect.df, '%.6f'), ' Hz']);
disp(' ');

% Test 2: Gaussian Pulse
disp('=== Gaussian Pulse ===');

sigma = 0.5;                      % Standard deviation

% Generate Gaussian pulse
x_gauss = A * exp(-t.^2 / (2*sigma^2));

% Apply Fourier Transform
[freq_gauss, mag_gauss, phase_gauss, ~, info_gauss] = fourierTransformFFT(x_gauss, fs, 0.01);

% Plot
figure('Name', 'Gaussian Pulse', 'Position', [150 150 1200 800]);

% Time domain
subplot(3,1,1);
plot(t, x_gauss, 'LineWidth', 1.5);
grid on;
xlabel('Time (s)');
ylabel('Amplitude');
title(['Gaussian Pulse (σ = ', num2str(sigma), ' s)']);
xlim([-3 3]);

% Magnitude spectrum
subplot(3,1,2);
plot(freq_gauss, mag_gauss, 'r', 'LineWidth', 1.5);
grid on;
xlabel('Frequency (Hz)');
ylabel('|X(f)|');
title('Magnitude Spectrum (Gaussian)');
xlim([0 10]);

% Phase spectrum
subplot(3,1,3);
plot(freq_gauss, phase_gauss, 'b', 'LineWidth', 1.5);
grid on;
xlabel('Frequency (Hz)');
ylabel('Phase (degrees)');
title('Phase Spectrum');
xlim([0 10]);

disp(['Original samples: ', num2str(info_gauss.N)]);
disp(['FFT points: ', num2str(info_gauss.N)]);
disp(['Frequency resolution: ', num2str(info_gauss.df, '%.6f'), ' Hz']);
disp(' ');

% Summary
disp('========================================');
disp('Test completed!');
disp('========================================');

%% Test: Custom Aperiodic Signal - Fourier Transform
% Uses customSignal_simple for user-defined pulse

clc; clearvars; close all;

% Setup Parameters
duration = 20;                    % Total time window (seconds)
N_samples = 200000;               % Number of samples
t = linspace(-duration/2, duration/2, N_samples);
fs = N_samples / duration;        % Sampling frequency
A = 5;                            % Amplitude
T_param = 2;                      % Parameter for pulse shaping (width parameter)

% Test 1: Custom Aperiodic Signal - Piecewise Pulse
disp('=== Custom Aperiodic Pulse (Piecewise) ===');

% Define custom pulse expression
% This creates a piecewise pulse centered at t=0
custom_expr = [...
    'x = zeros(size(tau));' newline ...
    'mask1 = abs(tau) < T/3;' newline ...
    'x(mask1) = (3/T) * tau(mask1);' newline ...
    'mask2 = abs(tau) >= T/3 & abs(tau) < T/2;' newline ...
    'x(mask2) = 1;' newline ...
];

% Generate custom pulse
x_custom1 = customSignal(t, T_param, A, false, custom_expr);

% Apply Fourier Transform
[freq1, mag1, phase1, ~, info1] = fourierTransformFFT(x_custom1, fs, 0.01);

% Plot
figure('Name', 'Custom Aperiodic Signal 1', 'Position', [100 100 1200 800]);

% Time domain
subplot(3,1,1);
plot(t, x_custom1, 'LineWidth', 1.5);
grid on;
xlabel('Time (s)');
ylabel('Amplitude');
title('Custom Piecewise Pulse (Time Domain)');
xlim([-5 5]);

% Magnitude spectrum
subplot(3,1,2);
plot(freq1, mag1, 'r', 'LineWidth', 1.5);
grid on;
xlabel('Frequency (Hz)');
ylabel('|X(f)|');
title('Fourier Transform Magnitude Spectrum');
xlim([0 15]);

% Phase spectrum
subplot(3,1,3);
plot(freq1, phase1, 'b', 'LineWidth', 1.5);
grid on;
xlabel('Frequency (Hz)');
ylabel('Phase (degrees)');
title('Phase Spectrum');
xlim([0 15]);

disp('Expression used:');
disp(custom_expr);
disp(['FFT points: ', num2str(info1.N)]);
disp(['Frequency resolution: ', num2str(info1.df, '%.6f'), ' Hz']);
disp(' ');

% Test 2: Custom Pulse - Exponential Decay from Center
disp('=== Custom Pulse - Exponential Decay ===');

custom_expr2 = [...
    'x = zeros(size(tau));' newline ...
    'mask = abs(tau) < 3*T;' newline ...
    'x(mask) = exp(-abs(tau(mask))/T);' newline ...
];

% Generate custom pulse
x_custom2 = customSignal(t, T_param, A, false, custom_expr2);

% Apply Fourier Transform
[freq2, mag2, phase2, ~, info2] = fourierTransformFFT(x_custom2, fs, 0.01);

% Plot
figure('Name', 'Custom Aperiodic Signal 2', 'Position', [150 150 1200 800]);

% Time domain
subplot(3,1,1);
plot(t, x_custom2, 'LineWidth', 1.5);
grid on;
xlabel('Time (s)');
ylabel('Amplitude');
title('Custom Exponential Decay Pulse (Time Domain)');
xlim([-5 5]);

% Magnitude spectrum
subplot(3,1,2);
plot(freq2, mag2, 'r', 'LineWidth', 1.5);
grid on;
xlabel('Frequency (Hz)');
ylabel('|X(f)|');
title('Fourier Transform Magnitude Spectrum');
xlim([0 15]);

% Phase spectrum
subplot(3,1,3);
plot(freq2, phase2, 'b', 'LineWidth', 1.5);
grid on;
xlabel('Frequency (Hz)');
ylabel('Phase (degrees)');
title('Phase Spectrum');
xlim([0 15]);

disp('Expression used:');
disp(custom_expr2);
disp(['FFT points: ', num2str(info2.N)]);
disp(['Frequency resolution: ', num2str(info2.df, '%.6f'), ' Hz']);
disp(' ');

% Test 3: Custom Pulse - Triangular Envelope
disp('=== Custom Pulse - Triangular Envelope ===');

custom_expr3 = [...
    'x = zeros(size(tau));' newline ...
    'mask = abs(tau) < T;' newline ...
    'x(mask) = 1 - abs(tau(mask))/T;' newline ...
];

% Generate custom pulse
x_custom3 = customSignal(t, T_param, A, false, custom_expr3);

% Apply Fourier Transform
[freq3, mag3, phase3, ~, info3] = fourierTransformFFT(x_custom3, fs, 0.01);

% Plot
figure('Name', 'Custom Aperiodic Signal 3', 'Position', [200 200 1200 800]);

% Time domain
subplot(3,1,1);
plot(t, x_custom3, 'LineWidth', 1.5);
grid on;
xlabel('Time (s)');
ylabel('Amplitude');
title('Custom Triangular Pulse (Time Domain)');
xlim([-5 5]);

% Magnitude spectrum
subplot(3,1,2);
plot(freq3, mag3, 'r', 'LineWidth', 1.5);
grid on;
xlabel('Frequency (Hz)');
ylabel('|X(f)|');
title('Fourier Transform Magnitude Spectrum');
xlim([0 15]);

% Phase spectrum
subplot(3,1,3);
plot(freq3, phase3, 'b', 'LineWidth', 1.5);
grid on;
xlabel('Frequency (Hz)');
ylabel('Phase (degrees)');
title('Phase Spectrum');
xlim([0 15]);

disp('Expression used:');
disp(custom_expr3);
disp(['FFT points: ', num2str(info3.N)]);
disp(['Frequency resolution: ', num2str(info3.df, '%.6f'), ' Hz']);
disp(' ');

% Test 4: Custom Pulse - Modulated Pulse
disp('=== Custom Pulse - Sinusoidally Modulated ===');

custom_expr4 = [...
    'x = zeros(size(tau));' newline ...
    'mask = abs(tau) < T;' newline ...
    'x(mask) = exp(-tau(mask).^2/(T/2)^2) .* cos(2*pi*5*tau(mask));' newline ...
];

% Generate custom pulse
x_custom4 = customSignal(t, T_param, A, false, custom_expr4);

% Apply Fourier Transform
[freq4, mag4, phase4, ~, info4] = fourierTransformFFT(x_custom4, fs, 0.01);

% Plot
figure('Name', 'Custom Aperiodic Signal 4', 'Position', [250 250 1200 800]);

% Time domain
subplot(3,1,1);
plot(t, x_custom4, 'LineWidth', 1.5);
grid on;
xlabel('Time (s)');
ylabel('Amplitude');
title('Custom Modulated Pulse (Time Domain)');
xlim([-5 5]);

% Magnitude spectrum
subplot(3,1,2);
plot(freq4, mag4, 'r', 'LineWidth', 1.5);
grid on;
xlabel('Frequency (Hz)');
ylabel('|X(f)|');
title('Fourier Transform Magnitude Spectrum (Shows Sidebands)');
xlim([0 15]);

% Phase spectrum
subplot(3,1,3);
plot(freq4, phase4, 'b', 'LineWidth', 1.5);
grid on;
xlabel('Frequency (Hz)');
ylabel('Phase (degrees)');
title('Phase Spectrum');
xlim([0 15]);

disp('Expression used:');
disp(custom_expr4);
disp(['FFT points: ', num2str(info4.N)]);
disp(['Frequency resolution: ', num2str(info4.df, '%.6f'), ' Hz']);
disp(' ');

% Summary
disp('========================================');
disp('Custom Aperiodic Signal Tests Completed!');
disp('========================================');
disp(' ');
disp('All custom pulses analyzed with Fourier Transform.');
disp('Each shows different spectral characteristics based on pulse shape.');


%% Full Cycle: Rectangular Pulse -> FFT -> Reconstruction
clc; clearvars; close all;

% --- 1. Parameters ---
fs = 1000;           % Sampling frequency
T_total = 4;         % Observation window (seconds)
t = -T_total/2 : 1/fs : T_total/2; 
width = 0.5;         % Pulse width
A = 5;               % Amplitude

% CONTROL: Frequency range to keep for reconstruction
f_cutoff = 10;       

% --- 2. Step 1: Generate Pulse (The "Base" Signal) ---
% Note: rectangularPulse(a, b, t) is 1 when a < t < b
x_orig = A * rectangularPulse(-width/2, width/2, t); 
N = length(x_orig);

% --- 3. Step 2: Forward FFT ---
X_full = fft(x_orig) / N; % Normalize by N 
freq_axis = (0:N-1) * (fs/N);

% --- 4. Step 3: Selection/Cleanup Logic ---
X_recons = zeros(size(X_full));

% Keep the range [0, f_cutoff] and its negative frequency mirror
mask = (freq_axis <= f_cutoff) | (freq_axis >= (fs - f_cutoff));
X_recons(mask) = X_full(mask);

% --- 5. Step 4: Inverse FFT (Reconstruct) ---
% Reverse the /N by multiplying by N
x_rec = real(ifft(X_recons) * N); 

% --- 6. Final Plot: Main and Reconstructed Only ---
figure('Color', 'w', 'Position', [100 100 850 450]);
plot(t, x_orig, 'Color', [0.7 0.7 0.7], 'LineWidth', 1.5, 'DisplayName', 'Original Pulse');
hold on;
plot(t, x_rec, 'r', 'LineWidth', 2, 'DisplayName', ['Reconstructed (0-', num2str(f_cutoff), ' Hz)']);

grid on;
title(['Reconstruction of a Square Pulse (f_{cutoff} = ', num2str(f_cutoff), ' Hz)']);
xlabel('Time (s)');
ylabel('Amplitude');
legend('Location', 'northeast');
ylim([-A*0.2 A*1.3]); % Adjust to see the Gibbs ripples
xlim([-1 1]);         % Zoom in on the pulse
%% Test Script: Pulse Reconstruction (Minimal Comparison)
clc; clearvars; close all;

% --- 1. Parameters ---
fs = 1000000;           % Sampling frequency
T_total = 2;         % Total time window (s)
t = -T_total/2 : 1/fs : T_total/2; 
width = 0.4;         % Pulse width (s)

% CONTROL: Change this to see the reconstruction quality change
f_cutoff = 100;       % Max frequency (Hz) included in reconstruction

% --- 2. Generate Rectangular Pulse ---
x = double(abs(t) <= width/2); 
N_orig = length(x);

% --- 3. Compute FFT with Zero-Padding ---
% Padding ensures the frequency spectrum is smooth enough to mask accurately
N_fft = 2^nextpow2(N_orig * 4); 
X = fft(x, N_fft) * (1/fs); 
freq_axis = (0:N_fft-1) * (fs/N_fft);

% --- 4. Selection Logic (The Frequency Range Mask) ---
X_recons = zeros(size(X));

% Define the "Pass-Band": Keep [0 to f_cutoff] and its negative frequency mirror
mask = (freq_axis <= f_cutoff) | (freq_axis >= (fs - f_cutoff));
X_recons(mask) = X(mask);

% --- 5. Inverse FFT (Reconstruct) ---
x_padded = ifft(X_recons) * fs;
x_rec = real(x_padded(1:N_orig)); % Trim padding to match original length

% --- 6. Plotting (Main Signal and Reconstructed Signal ONLY) ---
figure('Color', 'w', 'Position', [100, 100, 900, 450]);

plot(t, x, 'Color', [0.6 0.6 0.6], 'LineWidth', 1.5, 'DisplayName', 'Original Pulse'); 
hold on;
plot(t, x_rec, 'b', 'LineWidth', 2, 'DisplayName', ['Reconstructed (0-', num2str(f_cutoff), ' Hz)']);

% Formatting
grid on;
xlabel('Time (s)');
ylabel('Amplitude');
title(['Pulse Reconstruction: Target Frequency Range = ', num2str(f_cutoff), ' Hz']);
legend('Location', 'northeast');
ylim([-0.3 1.3]); % Set limits to clearly see ripples (Gibbs Phenomenon)
xlim([-0.8 0.8]); % Zoom in on the pulse area

%% Test Script: Triangular Pulse Reconstruction
clc; clearvars; close all;

% --- 1. Parameters ---
fs = 1000;           % Sampling frequency (Hz)
T_total = 4;         % Time window (s) - Large window for better resolution
t = -T_total/2 : 1/fs : T_total/2; 
width = 1.0;         % Pulse width (Base of the triangle)

% TARGET: Change this to see how much detail you keep!
f_cutoff = 8;        % Max frequency (Hz) to include 

% --- 2. Generate Triangular Pulse ---
% A triangle pulse is the result of 1 - abs(t) within the width
x = max(0, 1 - abs(t) / (width/2)); 
N_orig = length(x);

% --- 3. Compute FFT with Padding ---
N_fft = 2^nextpow2(N_orig * 4); 
X = fft(x, N_fft) * (1/fs); 
freq_axis = (0:N_fft-1) * (fs/N_fft);

% --- 4. Frequency Range Selection (Masking) ---
X_recons = zeros(size(X));
mask = (freq_axis <= f_cutoff) | (freq_axis >= (fs - f_cutoff));
X_recons(mask) = X(mask);

% --- 5. Inverse FFT (Reconstruct) ---
x_padded = ifft(X_recons) * fs;
x_rec = real(x_padded(1:N_orig));

% --- 6. Plotting (Main and Reconstructed Only) ---
figure('Color', 'w', 'Position', [100, 100, 800, 450]);

plot(t, x, 'Color', [0.6 0.6 0.6], 'LineWidth', 1.5, 'DisplayName', 'Original Triangle'); 
hold on;
plot(t, x_rec, 'r', 'LineWidth', 2, 'DisplayName', ['Reconstructed (0-', num2str(f_cutoff), ' Hz)']);

grid on;
xlabel('Time (s)');
ylabel('Amplitude');
title(['Triangle Pulse Reconstruction (f_{cutoff} = ', num2str(f_cutoff), ' Hz)']);
legend();
xlim([-1.5 1.5]); % Focus on the pulse area
ylim([-0.2 1.2]);

%% Generalized Harmonic Trend Test
clc; clearvars; close all;

% --- 1. Signal Setup ---
fs = 10000; f_fund = 50; P = 10;
t = 0:1/fs:(P/f_fund - 1/fs);
x_orig = square(2*pi*f_fund*t); % Works for ANY signal (square, sawtooth, etc.)
N = length(x_orig);
X_full = fft(x_orig)/N;

% --- 2. Trend Analysis using your 'count' logic ---
max_har_to_test = 60; 
thd_results = zeros(1, max_har_to_test);
actual_har_count = 1:max_har_to_test;

for n = 1:max_har_to_test
    % Generate reconstruction using exactly n 'existing' harmonics
    x_rec = reconstructFourierSeries(X_full, P, n);
    
    % Calculate the THD for this specific reconstruction
    thd_results(n) = computeTHD(x_orig, x_rec);
end

% --- 3. Plotting the Trend ---
figure('Color', 'w');
plot(actual_har_count, thd_results, '-o', 'LineWidth', 1.5, ...
    'MarkerFaceColor', 'b', 'MarkerEdgeColor', 'k');

grid on;
title('THD Trend (Count of Active Harmonics)');
xlabel('Number of Harmonics Successfully Reconstructed (n\_har)');
ylabel('Total Reconstruction Error (THD %)');

%% Aperiodic Pulse: Spectral Energy vs. Cutoff Frequency
clc; clearvars; close all;

% --- 1. Setup Signal (Single Rectangular Pulse) ---
fs = 1000;              % Sampling frequency
t = 0:1/fs:2;           % 2-second window
x_orig = zeros(size(t));
x_orig(t >= 0.8 & t <= 1.2) = 1; % 0.4s pulse
N_orig = length(x_orig);

% Forward FFT (using your normalization)
X_full = fft(x_orig) / fs; 

% --- 2. Calculate Energy Trend ---
f_cutoffs = 1:1:100;    % Test cutoffs from 1 Hz to 100 Hz
energy_trend = zeros(size(f_cutoffs));

for i = 1:length(f_cutoffs)
    % Call your logic/function
    energy_trend(i) = spectralEnergy(X_full, fs, f_cutoffs(i));
end

% --- 3. Plotting the Result ---
figure('Color', 'w', 'Position', [100 100 800 500]);
plot(f_cutoffs, energy_trend, 'b', 'LineWidth', 2.5);
hold on;

% Highlight key points
check_freqs = 10:10:100;
for fc = check_freqs
    val = spectralEnergy(X_full, fs, fc);
    plot(fc, val, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 8);
    text(fc + 2, val - 3, [num2str(round(val,1)), '%'], 'FontSize', 10, 'FontWeight', 'bold');
end

grid on;
title('Spectral Energy Accumulation (Aperiodic Pulse)');
xlabel('Cutoff Frequency (f_{cutoff}) [Hz]');
ylabel('Total Energy Captured [%]');
ylim([0 105]);
