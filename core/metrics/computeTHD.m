function thd_val = computeTHD(x_orig, x_rec)
    % computeTHD: Measures reconstruction fidelity for ANY signal.
    % No assumptions made about harmonics, symmetry, or signal type.
    
    % 1. Ensure signals are vectors and the same length
    x_orig = x_orig(:);
    x_rec = x_rec(:);
    N = min(length(x_orig), length(x_rec));
    
    % 2. Calculate the "Error Signal" (The Residual)
    % This represents everything lost during your FFT manipulation
    error_signal = x_orig(1:N) - x_rec(1:N);
    
    % 3. Calculate Ratio of Error Energy to Original Energy
    % norm(A) is equivalent to sqrt(sum(A.^2))
    if norm(x_orig) > 0
        thd_val = (norm(error_signal) / norm(x_orig)) * 100;
    else
        thd_val = 0;
    end
end