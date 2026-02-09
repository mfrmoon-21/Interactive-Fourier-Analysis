function [energy_pct, total_E, rec_E] = spectralEnergy(X_full, fs, f_cutoff)
    % computeSpectralEnergy: Calculates energy preservation for aperiodic pulses
    % Inputs:
    %   X_full   - The full complex FFT (from your forward transform)
    %   fs       - Sampling frequency
    %   f_cutoff - The cutoff frequency used in reconstruction (Hz)
    
    N_fft = length(X_full);
    freq_axis = (0:N_fft-1) * (fs / N_fft);
    
    % --- STEP 1: Use the same mask as your reconstruction ---
    mask = (freq_axis <= f_cutoff) | (freq_axis >= (fs - f_cutoff));
    
    % --- STEP 2: Calculate Energies (Parseval's Theorem) ---
    % Energy is the sum of magnitudes squared
    total_E = sum(abs(X_full).^2);
    rec_E   = sum(abs(X_full(mask)).^2);
    
    % --- STEP 3: Percentage ---
    if total_E > 0
        energy_pct = (rec_E / total_E) * 100;
    else
        energy_pct = 0;
    end
end