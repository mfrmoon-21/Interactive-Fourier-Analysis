function plotReconstruction(t, x_orig, x_rec, isPeriodic)
    plot(t, x_orig, 'Color', [0.7 0.7 0.7], 'LineWidth', 2, 'DisplayName', 'Original');
    hold on;
    plot(t, x_rec, 'r', 'LineWidth', 1, 'DisplayName', 'Reconstructed');
    hold off;
    
    grid on; legend show;
    if isPeriodic
        title('Periodic Reconstruction (Gibbs Phenomenon)');
    else
        title('Aperiodic Reconstruction (Bandwidth Limited)');
    end
    xlabel('Time (s)'); ylabel('Amplitude');
end