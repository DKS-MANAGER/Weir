function experimental_validation()
% EXPERIMENTAL_VALIDATION Validate 1D FVM on Weir 3 (coupled internal) & Weir 4 (topography)
%   over the exact 1.2 m VAMONOS measurement window (outlet at x = 1.2 m == raw Y = 0).
    setup_project();
    p = parameters();
    baseDir = fullfile(fileparts(fileparts(mfilename('fullpath'))), ...
        '02_Data', 'VAMONOS', 'Processed_data', 'Processed_data');
    outDir = fullfile(fileparts(fileparts(mfilename('fullpath'))), '09_Results');

    L = 1.2; dx = 0.025;
    x = 0:dx:L;
    x_weir = 1.2 - 0.805; % 0.395 m
    i_weir = find(x >= x_weir, 1);

    cases = { ...
        'Weir3-Rect\W3Test1_Result.txt',      'internal', 1.99; ...
        'Weir3-Rect\W3Test2_Result.txt',      'internal', 1.99; ...
        'Weir4-RectSlope\W4Test1_Result.txt', 'topo',     0.0;  ...
        'Weir4-RectSlope\W4Test2_Result.txt', 'topo',     0.0   ...
    };

    nC = size(cases, 1);
    c_names = cell(nC, 1);
    Bias_mm = zeros(nC, 1);
    MAE_mm = zeros(nC, 1);
    RMSE_mm = zeros(nC, 1);
    MaxErr_mm = zeros(nC, 1);
    MassErr = zeros(nC, 1);

    opts.CFL = 0.4; opts.max_iter = 150000; opts.tol_y = 1e-6; opts.tol_q = 1e-6;

    fig = figure('Visible', 'off');
    for k = 1:nC
        t = read_vamonos_data(fullfile(baseDir, cases{k, 1}));
        c_names{k} = t.title;
        y_down = t.z_sec_mean_m(1); % raw Y = 0 -> x = 1.2 m (exact outlet)

        if strcmp(cases{k, 2}, 'internal')
            zb = zeros(size(x));
            [y_sv, ~, info] = solve_internal_weir_steady(x, zb, p.B, p.n, t.Q_m3s, y_down, i_weir, 0.200, cases{k, 3});
        else
            zb = weir_topography(x, 0.200, 0.0, x_weir, 0.0, 0.396);
            opts.y_init = max(y_down + 0.08 - zb, 0.04);
            [y_sv, ~, info] = shallow_water(x, zb, p.B, p.n, t.Q_m3s, y_down, opts);
        end
        assert(info.converged, 'Solver did not converge for %s', t.title);

        x_meas = 1.2 - t.x_long_section_m;
        H_sim = interp1(x, y_sv + zb, x_meas, 'linear', 'extrap');
        m = error_metrics(H_sim, t.z_sec_mean_m);

        Bias_mm(k) = mean(H_sim(:) - t.z_sec_mean_m(:)) * 1000;
        MAE_mm(k) = m.MAE * 1000;
        RMSE_mm(k) = m.RMSE * 1000;
        MaxErr_mm(k) = m.MaxErr * 1000;
        MassErr(k) = info.mass_err;

        subplot(2, 2, k);
        plot(x, y_sv + zb, 'b-', 'LineWidth', 1.4); hold on;
        plot(x_meas, t.z_sec_mean_m, 'ro', 'MarkerSize', 4);
        plot(x, zb, 'k-', 'LineWidth', 1.0);
        xlim([0, 1.2]); grid on;
        title(sprintf('%s (MAE=%.1f mm)', t.title, MAE_mm(k)), 'FontSize', 9);
        xlabel('x (m)'); ylabel('Elevation (m)');
    end
    saveas(fig, fullfile(outDir, 'figures', 'fig_vamonos_validation.png'));
    close(fig);

    T_val = table(c_names, Bias_mm, MAE_mm, RMSE_mm, MaxErr_mm, MassErr, ...
        'VariableNames', {'Test', 'Bias_mm', 'MAE_mm', 'RMSE_mm', 'MaxErr_mm', 'MassErr'});
    writetable(T_val, fullfile(outDir, 'tables', 'experimental_validation.csv'));
    disp(T_val);
end
