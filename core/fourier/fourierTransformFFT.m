function [freq, magnitude, phase, fullFFT, fftInfo] = fourierTransformFFT(x, fs, thresholdPercent)
    % Compute Fourier Transform using FFT for aperiodic signals
    %
    % Inputs:
    %   x                 - Input signal (time-domain, aperiodic/pulse)
    %   fs                - Sampling frequency (Hz)
    %   thresholdPercent  - Threshold percentage (default: 0.1)
    %                       Frequency components weaker than this % of max
    %                       magnitude are zeroed (for aperiodic signals,
    %                       we use % of max instead of fundamental)
    %
    % Outputs:
    %   freq              - Frequency axis (Hz) for non-zero components only
    %   magnitude         - Magnitude spectrum |X(f)| for non-zero components
    %   phase             - Phase spectrum in degrees for non-zero components
    %   fullFFT           - Complete normalized FFT array
    %   fftInfo           - Structure containing additional FFT information
    %                       .fullFreqAxis      - Complete frequency axis
    %                       .N                 - Number of samples
    %                       .threshold         - Threshold value used
    %                       .maxMagnitude      - Maximum magnitude in spectrum
    %                       .fs                - Sampling frequency
    %
    % Example:
    %   t = linspace(-5, 5, 10000);
    %   x = exp(-t.^2);  % Gaussian pulse
    %   [f, mag, phase, ~, info] = fourierTransformFFT(x, 1000, 0.1);
    %   plot(f, mag);
    
    % Set default threshold if not provided
    if nargin < 3
        thresholdPercent = 0.1; % Default: 0.1% of maximum magnitude
                                % Lower than Fourier Series because aperiodic
                                % signals have continuous spectra
    end
    
    % =========================================================================
    % STEP 1: FFT COMPUTATION WITH NORMALIZATION
    % =========================================================================
    N = length(x);                    % Total number of samples
    X = fft(x) / N;                   % Compute FFT and normalize by N
                                      % For aperiodic signals, this gives
                                      % approximation of continuous FT
    
    % =========================================================================
    % STEP 2: CREATE FREQUENCY AXIS
    % =========================================================================
    % Full frequency axis from 0 to fs
    % FFT returns N frequency bins spanning from 0 to fs
    fullFreqAxis = fs * (0:N-1) / N;
    
    % Extract only positive frequencies (first half of spectrum)
    % For real signals, negative frequencies are redundant
    half = 1:floor(N/2);              % Indices for positive frequencies only
    
    % =========================================================================
    % STEP 3: DETERMINE THRESHOLD BASED ON MAXIMUM MAGNITUDE
    % =========================================================================
    % For aperiodic signals, we don't have a "fundamental" frequency
    % Instead, we use the maximum magnitude in the spectrum as reference
    maxMagnitude = max(abs(X(half)));
    
    % Calculate threshold as a percentage of the maximum magnitude
    % This helps remove noise floor and insignificant frequency components
    thresholdValue = (thresholdPercent / 100) * maxMagnitude;
    
    % =========================================================================
    % STEP 4: CLEAN FFT BY REMOVING SMALL VALUES
    % =========================================================================
    % Create a cleaned version where values below threshold are zeroed
    % Unlike periodic signals, aperiodic signals have continuous spectra
    % So we might have many non-zero values, threshold helps focus on main content
    cleanedFFT = X .* (abs(X) > thresholdValue);
    
    % =========================================================================
    % STEP 5: EXTRACT NON-ZERO COMPONENTS FROM POSITIVE FREQUENCIES
    % =========================================================================
    % Find indices where cleaned FFT has non-zero values (only in positive half)
    nonzeroIdx = abs(cleanedFFT(half)) > 0;
    
    % IMPORTANT: Always include DC component (f=0) to avoid discontinuity at start
    % Even if it's below threshold, we need it for smooth curves
    if length(nonzeroIdx) > 0
        nonzeroIdx(1) = true;  % Force include first bin (DC/f=0)
    end
    
    % Extract frequency axis for non-zero components only
    freq = fullFreqAxis(half);        % Take positive frequencies
    %freq = freq(nonzeroIdx);          % Keep only non-zero locations
    
    % =========================================================================
    % STEP 6: EXTRACT MAGNITUDE SPECTRUM
    % =========================================================================
    % Magnitude is the absolute value of the complex FFT coefficients
    % For aperiodic signals, this represents the amplitude density
    magnitude = abs(cleanedFFT(half));     % Magnitude of positive frequencies
    %magnitude = magnitude(nonzeroIdx);     % Keep only non-zero components
    
    % =========================================================================
    % STEP 7: EXTRACT PHASE SPECTRUM
    % =========================================================================
    % Phase is the angle of the complex FFT coefficients
    % Shows the phase relationship of different frequency components
    %phaseRad = angle(cleanedFFT(half));         % Phase in radians
    %phase = rad2deg(phaseRad);                  % Convert to degrees
    %phase = phase(nonzeroIdx);                  % Keep only non-zero components

    rawPhase = angle(cleanedFFT(half));
    
    % If magnitude is basically zero, the phase should be zero
    rawPhase(abs(cleanedFFT(half)) <= thresholdValue) = 0; 
    
    phase = rad2deg(rawPhase);
    
    % =========================================================================
    % STEP 8: STORE ADDITIONAL INFORMATION
    % =========================================================================
    % Package additional information useful for analysis and reconstruction
    fftInfo.fullFreqAxis = fullFreqAxis;        % Complete frequency axis
    fftInfo.fullFFT = X;                        % Complete normalized FFT
    fftInfo.N = N;                              % Number of samples
    fftInfo.threshold = thresholdValue;         % Threshold used for cleaning
    fftInfo.maxMagnitude = maxMagnitude;        % Maximum magnitude in spectrum
    fftInfo.fs = fs;                            % Sampling frequency
    fftInfo.df = fs / N;                        % Frequency resolution
    
    % Store the full FFT output for potential reconstruction
    fullFFT = X;
    
end