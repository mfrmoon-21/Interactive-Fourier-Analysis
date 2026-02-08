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
