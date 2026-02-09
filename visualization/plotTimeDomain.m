function plotTimeDomain(t, x, isPeriodic, P)
    plot(t, x, 'k', 'LineWidth', 1.5);
    grid on;
    xlabel('Time (s)'); ylabel('Amplitude');
    
    if isPeriodic
        title(['Periodic Signal (Showing ', num2str(P), ' Cycles)']);
        % Zoom to first 2 cycles for better visibility
        if P > 2
            xlim([t(1), t(1) + (t(end)-t(1))*(2/P)]);
        end
    else
        title('Aperiodic Pulse (Time Domain)');
        xlim([t(1) t(end)]);
    end
end