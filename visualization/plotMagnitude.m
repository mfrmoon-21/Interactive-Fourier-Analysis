function plotMagnitude(freqs, X_mag, isPeriodic, maxFreqDisplay)
    % Plot magnitude spectrum with automatic or manual frequency range
    %
    % Inputs:
    %   freqs           - Frequency axis (Hz)
    %   X_mag           - Magnitude values
    %   isPeriodic      - Boolean flag (true for periodic, false for aperiodic)
    %   maxFreqDisplay  - (Optional) Maximum frequency to display
    %                     If not provided, auto-calculates based on signal type
    
    % Auto-calculate display range if not provided
    if nargin < 4 || isempty(maxFreqDisplay)
        if isPeriodic
            % For periodic: show up to 20th harmonic or max available
            nonzero_idx = find(X_mag > max(X_mag)*0.01); % Find significant harmonics
            if ~isempty(nonzero_idx)
                maxFreqDisplay = min(freqs(nonzero_idx(end)) * 1.2, max(freqs)/2);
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
        stem(freqs, X_mag, 'Marker', '.', 'LineWidth', 1.5, 'Color', [0.8 0.2 0.2]);
        title('Magnitude Spectrum: Line Spectra (Periodic)');
    else
        % Continuous frequency distribution - use line plot
        plot(freqs, X_mag, 'LineWidth', 1.5, 'Color', [0.2 0.4 0.8]);
        title('Magnitude Spectrum: Continuous (Aperiodic)');
    end
    
    grid on;
    xlabel('Frequency (Hz)'); 
    ylabel('|X(f)|');
    xlim([0 maxFreqDisplay]); % Show only relevant frequency range
    
    % Add minor gridlines for better readability
    ax = gca;
    ax.MinorGridAlpha = 0.1;
    grid minor;
end