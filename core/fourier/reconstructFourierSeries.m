function x_rec = reconstructFourierSeries(X, P, n_har)
    % Inputs:
    %   X     - Full normalized FFT (fft(x)/N)
    %   P     - Number of cycles in the original signal
    %   n_har - Number of harmonics to use for reconstruction
    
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
        % (Your 'tres' logic ensures we don't pick up noise)
        if abs(X(bin)) > 1e-6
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