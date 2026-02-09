function [freq, magnitude, phase, fullFFT, fftInfo] = fourierTransformFFT_2(x, fs, thresholdPercent)
   % HIGH-PRECISION FOURIER TRANSFORM
    % Normalizes as a continuous transform approximation
    if nargin < 3, thresholdPercent = 0.01; end % Default very sensitive
    
    N = length(x);
    
    % 1. Compute FFT and scale by sampling period (1/fs)
    % This maps the discrete FFT to the continuous Fourier Integral
    X_raw = fft(x) / fs; 
    
    % 2. Extract positive frequencies
    % Using ceil to handle both even and odd N precisely
    numBins = floor(N/2) + 1;
    X_pos = X_raw(1:numBins);
    
    % 3. Create high-precision frequency axis
    freq = (0:numBins-1) * (fs / N);
    
    % 4. Magnitude Calculation
    magnitude = abs(X_pos);
    maxMag = max(magnitude);
    
    % 5. Dynamic Noise Floor Cleaning
    % Thresholding prevents random phase rotations from floating-point errors
    threshold = (thresholdPercent / 100) * maxMag;
    
    % 6. Precision Phase Extraction
    % We use 'unwrap' to ensure smooth phase transitions across lobes
    rawPhase = angle(X_pos);
    
    % Noise Gate: If magnitude is negligible, phase is irrelevant (set to 0)
    rawPhase(magnitude < threshold) = 0; 
    
    % Optional: Unwrap to see continuous phase trends
    phase = rad2deg(rawPhase);
    
    % 7. Pack Info
    fullFFT = X_raw;
    fftInfo.N = N;
    fftInfo.fs = fs;
    fftInfo.df = fs/N;
    fftInfo.energy = sum(abs(x).^2) / fs; % Parseval's energy check
end