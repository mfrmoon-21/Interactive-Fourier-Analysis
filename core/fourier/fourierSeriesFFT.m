function [freq, magnitude, phase, cleanedFFT, fftInfo] = fourierSeriesFFT(x, fs, f, P, thresholdPercent)
    % Compute Fourier Series coefficients using FFT for periodic signals
    %
    % Inputs:
    %   x                 - Input signal (time-domain)
    %   fs                - Sampling frequency (Hz)
    %   f                 - Fundamental frequency of the signal (Hz)
    %   P                 - Number of periods/cycles in the signal
    %   thresholdPercent  - Threshold percentage (default: 1)
    %                       Harmonics weaker than this % of fundamental are zeroed
    %
    % Outputs:
    %   freq              - Frequency axis (Hz) for non-zero harmonics only
    %   magnitude         - Magnitude spectrum |X(f)| for non-zero harmonics
    %   phase             - Phase spectrum in degrees for non-zero harmonics
    %   cleanedFFT        - Full FFT array with small values removed
    %   fftInfo           - Structure containing additional FFT information
    %                       .fullFreqAxis   - Complete frequency axis
    %                       .fullFFT        - Complete normalized FFT
    %                       .N              - Number of samples
    %                       .fundamentalBin - Bin index of fundamental frequency
    %                       .threshold      - Threshold value used
    %
    % Example:
    %   t = 0:1/10000:0.3-1/10000;
    %   x = square(2*pi*100*t);
    %   [f, mag, phase, ~, info] = fourierSeriesFFT(x, 10000, 100, 30, 1);
    %   stem(f, mag);
    
    % Set default threshold if not provided
    if nargin < 5
        thresholdPercent = 1; % Default: 1% of fundamental
    end
    
    % =========================================================================
    % STEP 1: FFT COMPUTATION WITH NORMALIZATION
    % =========================================================================
    N = length(x);                    % Total number of samples
    X = fft(x) / N;                   % Compute FFT and normalize by N
                                      % This gives the actual amplitude of each
                                      % frequency component (Fourier coefficient)
    
    % =========================================================================
    % STEP 2: CREATE FREQUENCY AXIS
    % =========================================================================
    % Full frequency axis from 0 to fs
    % The FFT returns N frequency bins spanning from 0 to fs
    fullFreqAxis = fs * (0:N-1) / N;
    
    % Extract only positive frequencies (first half of spectrum)
    % For real signals, negative frequencies are redundant (complex conjugate)
    half = 1:floor(N/2);              % Indices for positive frequencies only
    
    % =========================================================================
    % STEP 3: DETERMINE FUNDAMENTAL BIN AND THRESHOLD
    % =========================================================================
    % The fundamental frequency bin corresponds to the first harmonic
    % For a signal with P periods: bin_index = P + 1 (MATLAB indexing starts at 1)
    % At frequency f, the bin index is: (f/fs) * N = (1/T) / fs * N = N/P
    % Since we have P complete cycles in N samples
    fundamentalBin = P + 1;           % Index of fundamental frequency in FFT
    
    % Calculate threshold as a percentage of the fundamental's magnitude
    % Only harmonics with magnitude > threshold will be kept
    thresholdValue = (thresholdPercent / 100) * abs(X(fundamentalBin));
    
    % =========================================================================
    % STEP 4: CLEAN FFT BY REMOVING SMALL VALUES
    % =========================================================================
    % Create a cleaned version of FFT where values below threshold are zeroed
    % This removes noise and weak harmonics that don't significantly contribute
    cleanedFFT = X .* (abs(X) > thresholdValue);
    
    % =========================================================================
    % STEP 5: EXTRACT NON-ZERO HARMONICS FROM POSITIVE FREQUENCIES
    % =========================================================================
    % Find indices where cleaned FFT has non-zero values (only in positive half)
    nonzeroIdx = abs(cleanedFFT(half)) > 0;
    
    % Extract frequency axis for non-zero harmonics only
    freq = fullFreqAxis(half);        % Take positive frequencies
    freq = freq(nonzeroIdx);          % Keep only non-zero locations
    
    % =========================================================================
    % STEP 6: EXTRACT MAGNITUDE SPECTRUM
    % =========================================================================
    % Magnitude is the absolute value of the complex FFT coefficients
    magnitude = abs(cleanedFFT(half));     % Magnitude of positive frequencies
    magnitude = magnitude(nonzeroIdx);     % Keep only non-zero harmonics
    
    % =========================================================================
    % STEP 7: EXTRACT PHASE SPECTRUM
    % =========================================================================
    % Phase is the angle of the complex FFT coefficients
    % angle() returns radians, convert to degrees for easier interpretation
    phaseRad = angle(cleanedFFT(half));         % Phase in radians
    phase = rad2deg(phaseRad);                  % Convert to degrees
    phase = phase(nonzeroIdx);                  % Keep only non-zero harmonics
    
    % =========================================================================
    % STEP 8: STORE ADDITIONAL INFORMATION
    % =========================================================================
    % Package additional information that might be useful for reconstruction
    fftInfo.fullFreqAxis = fullFreqAxis;        % Complete frequency axis
    fftInfo.fullFFT = X;                        % Complete normalized FFT
    fftInfo.N = N;                              % Number of samples
    fftInfo.fundamentalBin = fundamentalBin;    % Fundamental frequency bin
    fftInfo.threshold = thresholdValue;         % Threshold used for cleaning
    fftInfo.P = P;                              % Number of periods
    fftInfo.f = f;                              % Fundamental frequency
    fftInfo.fs = fs;                            % Sampling frequency
    
end