function tanh_sensitivity()
% TANH_SENSITIVITY Compare internal_weir.m tanh blend widths against sharp r=0.67.
    setup_project();
    outDir = fullfile(fileparts(fileparts(mfilename('fullpath'))), '09_Results');

    B = 0.50; Cd = 1.99; zb = 0.0; zw = 0.200;
    zU = 0.320;
    r_grid = linspace(0.45, 0.90, 200);
    zD_grid = zb + r_grid * (zU - zb);

    Q_sharp = zeros(size(r_grid));
    Q_005   = zeros(size(r_grid));
    Q_020   = zeros(size(r_grid));
    Q_050   = zeros(size(r_grid));

    for k = 1:numel(r_grid)
        r = r_grid(k); zD = zD_grid(k);
        Qf = Cd * B * (zU - zw)^(3/2);
        Qs = 2.6 * Cd * B * max(0.0, zD - zw) * (zU - zw)^(1/2);
        if r < 0.67, Q_sharp(k) = Qf; else, Q_sharp(k) = Qs; end
        w005 = 0.5 * (1 + tanh((r - 0.67)/0.005)); Q_005(k) = (1-w005)*Qf + w005*Qs;
        w020 = 0.5 * (1 + tanh((r - 0.67)/0.020)); Q_020(k) = (1-w020)*Qf + w020*Qs;
        w050 = 0.5 * (1 + tanh((r - 0.67)/0.050)); Q_050(k) = (1-w050)*Qf + w050*Qs;
    end

    fig = figure('Visible', 'off');
    plot(r_grid, Q_sharp*1000, 'k-', 'LineWidth', 1.8); hold on;
    plot(r_grid, Q_005*1000, 'b--', 'LineWidth', 1.2);
    plot(r_grid, Q_020*1000, 'r-.', 'LineWidth', 1.4);
    plot(r_grid, Q_050*1000, 'g:', 'LineWidth', 1.4);
    xline(0.67, '--k', 'r = 0.67'); grid on;
    xlabel('Submergence ratio r = (z_D - z_b)/(z_U - z_b)');
    ylabel('Discharge Q (L/s)');
    legend('Sharp piecewise', 'tanh (w=0.005)', 'tanh (w=0.020, used)', 'tanh (w=0.050)', 'Location', 'southwest');
    title('Sensitivity to tanh Transition Width Around r = 0.67');
    exportgraphics(fig, fullfile(outDir, 'figures', 'fig_tanh_sensitivity.png'), 'Resolution', 300);
    close(fig);
    fprintf('Max diff (w=0.020 vs sharp) at r=0.67+-0.05: %.2f L/s\n', max(abs(Q_020 - Q_sharp))*1000);
end
