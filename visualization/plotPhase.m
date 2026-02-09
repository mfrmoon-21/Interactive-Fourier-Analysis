function plotPhase(freqs, X_phase, X_mag, isPeriodic, maxFreqDisplay)
    % Plot phase spectrum with noise suppression and smart display range
    %
    % Inputs:
    %   freqs           - Frequency axis (Hz)
    %   X_phase         - Phase values (degrees)
    %   X_mag           - Magnitude values (for noise suppression)
    %   isPeriodic      - Boolean flag (true for periodic, false for aperiodic)
    %   maxFreqDisplay  - (Optional) Maximum frequency to display
    
    % Suppress noise phase for small magnitudes
    % Use 0.1% of max magnitude as threshold for phase validity
    mag_threshold = max(X_mag) * 0.001;
    X_phase_clean = X_phase;
    X_phase_clean(X_mag < mag_threshold) = 0;
    
    % Auto-calculate display range if not provided
    if nargin < 5 || isempty(maxFreqDisplay)
        if isPeriodic
            % For periodic: show up to 20th harmonic or max available
            significant_idx = find(X_mag > max(X_mag)*0.01);
            if ~isempty(significant_idx)
                maxFreqDisplay = min(freqs(significant_idx(end)) * 1.2, max(freqs)/2);
            else
                maxFreqDisplay = max(freqs)/2;
            end
        else
            % For aperiodic: show where 99% of energy is contained
            cumEnergy = cumsum(X_mag.^2) / sum(X_mag.^2);
            idx_99 = find(cumEnergy >= 0.99, 1, 'first');
            if ~isempty(idx_99)
                maxFreqDisplay = min(freqs(idx_99) * 1.5, max(freqs)/2);
            else
                maxFreqDisplay = max(freqs)/2;
            end
        end
    end
    
    % Create the plot
    if isPeriodic
        % Discrete harmonics - use stem plot
        stem(freqs, X_phase_clean, 'Marker', 'o', 'LineWidth', 1.5, ...
             'MarkerSize', 4, 'Color', [0.2 0.6 0.2]);
        title('Phase Spectrum (Harmonics)');
    else
        % Continuous frequency distribution - use line plot
        plot(freqs, X_phase_clean, 'LineWidth', 1.5, 'Color', [0.6 0.2 0.6]);
        title('Phase Spectrum (Continuous)');
    end
    
    grid on;
    xlabel('Frequency (Hz)'); 
    ylabel('Phase (degrees)');
    xlim([0 maxFreqDisplay]);
    ylim([-200 200]); % Standard phase range with some margin
    
    % Add reference line at 0 degrees
    hold on;
    plot([0 maxFreqDisplay], [0 0], 'k--', 'LineWidth', 0.5, 'HandleVisibility', 'off');
    hold off;
    
    % Add minor gridlines
    ax = gca;
    ax.MinorGridAlpha = 0.1;
    grid minor;
end