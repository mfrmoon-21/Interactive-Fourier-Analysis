function plotEnergy(f_range, energy_trend, isPeriodic)
    if isPeriodic
        % Step-like accumulation
        stairs(f_range, energy_trend, 'LineWidth', 2, 'Color', [0 0.5 0]);
        title('Harmonic Energy Accumulation');
    else
        % Smooth accumulation
        plot(f_range, energy_trend, 'b', 'LineWidth', 2);
        title('Spectral Energy Preservation (Aperiodic)');
    end
    grid on;
    xlabel('Frequency / Harmonics'); ylabel('Energy Captured (%)');
    ylim([0 105]);
end