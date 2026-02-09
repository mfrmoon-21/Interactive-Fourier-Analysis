function [t_rec, x_rec] = reconstructPulse(X_full, fs, N_orig, f_cutoff)
    % Inputs:
    %   X_full   - The full complex FFT (from your fourierTransformFFT)
    %   fs       - Sampling frequency
    %   N_orig   - Original number of time-domain samples
    %   f_cutoff - The maximum frequency (Hz) to include in reconstruction

    N_fft = length(X_full);
    freq_axis = (0:N_fft-1) * (fs / N_fft); % Full frequency axis
    
    % --- STEP 1: Create the Selection Mask ---
    % We must keep the Low-Pass range AND its negative mirror
    mask = (freq_axis <= f_cutoff) | (freq_axis >= (fs - f_cutoff));
    
    % --- STEP 2: Filter the Spectrum ---
    X_limited = zeros(size(X_full));
    X_limited(mask) = X_full(mask);
    
    % --- STEP 3: Inverse Transform ---
    % Scale by fs to undo the (1/fs) normalization used in your forward FFT
    x_padded = ifft(X_limited) * fs;
    
    % --- STEP 4: Final Cleanup ---
    x_rec = real(x_padded(1:N_orig)); % Remove padding and tiny imaginary noise
    t_rec = (0:N_orig-1) / fs;
end