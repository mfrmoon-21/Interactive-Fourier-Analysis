function plotPhase(freqs, X_phase, X_mag, isPeriodic)
    % Suppress noise phase for small magnitudes
    X_phase(X_mag < 1e-6) = 0;
    
    if isPeriodic
        stem(freqs, X_phase, 'Marker', 'none');
        title('Phase Spectrum (Harmonics)');
    else
        plot(freqs, X_phase, 'LineWidth', 1);
        title('Phase Spectrum (Continuous)');
    end
    grid on;
    xlabel('Frequency (Hz)'); ylabel('Phase (rad)');
    xlim([0 max(freqs)/2]);
end