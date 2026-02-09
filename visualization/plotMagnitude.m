function plotMagnitude(freqs, X_mag, isPeriodic)
    if isPeriodic
        % Discrete harmonics
        stem(freqs, X_mag, 'Marker', '.', 'LineWidth', 1);
        title('Magnitude Spectrum: Line Spectra (Periodic)');
    else
        % Continuous frequency distribution
        plot(freqs, X_mag, 'LineWidth', 1.5);
        title('Magnitude Spectrum: Continuous (Aperiodic)');
    end
    grid on;
    xlabel('Frequency (Hz)'); ylabel('|X(f)|');
    xlim([0 max(freqs)/2]); % Show positive frequencies
end