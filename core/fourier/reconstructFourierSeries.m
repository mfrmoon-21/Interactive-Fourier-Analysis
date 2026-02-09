function x_rec = reconstructFourierSeries(X, P, n_har, threshold)
    % Reconstruct periodic signal using selected harmonics from FFT
    %
    % Inputs:
    %   X         - Full normalized FFT (fft(x)/N) - should be cleaned FFT
    %   P         - Number of cycles in the original signal
    %   n_har     - Number of harmonics to use for reconstruction
    %   threshold - (Optional) Magnitude threshold to consider a harmonic valid
    %               Default: 1e-10 (essentially zero-check)
    %
    % Output:
    %   x_rec     - Reconstructed time-domain signal
    %
    % Note: This function works with the cleaned FFT output from fourierSeriesFFT
    %       The cleaning threshold is already applied there, so we just need
    %       to avoid numerical noise here.
    
    % Set default threshold if not provided
    if nargin < 4
        threshold = 1e-10;  % Very small, just to avoid numerical noise
    end
    
    N = length(X);
    X_recons = zeros(size(X)); % Start with a blank spectrum
    
    % Step 1: Include DC Component (Harmonic 0)
    X_recons(1) = X(1);
    
    % Step 2: Loop to pick the requested number of harmonics
    count = 0;
    k = 1; % Start at the first harmonic (fundamental)
    
    while count < n_har
        bin = (k * P) + 1; % Locate the bin for harmonic k
        
        % Ensure we don't go past the Nyquist frequency
        if bin > floor(N/2)
            break; 
        end
        
        % Check if this bin actually contains significant energy
        % Since X should already be cleaned by fourierSeriesFFT,
        % we only need to check if it's non-zero (avoiding numerical noise)
        if abs(X(bin)) > threshold
            % Copy positive frequency
            X_recons(bin) = X(bin);
            % Copy negative frequency (Conjugate Symmetry)
            X_recons(N - bin + 2) = conj(X(bin));
            
            count = count + 1;
        end
        k = k + 1;
    end
    
    % Step 3: Inverse FFT
    % Multiply by N to undo the normalization used in the forward FFT
    x_rec = real(ifft(X_recons * N));
end