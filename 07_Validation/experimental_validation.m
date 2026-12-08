function experimental_validation()
% EXPERIMENTAL_VALIDATION Validate Weir 3 (Steady Split-Reach Internal-Weir)
%   and Weir 4 (1D Saint-Venant Topography FVM) over the 1.2 m VAMONOS window.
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
        'Weir3-Rect\W3Test1_Result.txt',      'Steady_SplitReach_Internal', 1.99; ...
        'Weir3-Rect\W3Test2_Result.txt',      'Steady_SplitReach_Internal', 1.99; ...
        'Weir4-RectSlope\W4Test1_Result.txt', '1D_SaintVenant_FVM_Topo',    0.0;  ...
        'Weir4-RectSlope\W4Test2_Result.txt', '1D_SaintVenant_FVM_Topo',    0.0   ...
    };

    nC = size(cases, 1);
    c_names = cell(nC, 1);
    methods = cases(:, 2);
    Bias_mm = zeros(nC, 1);
    MAE_mm = zeros(nC, 1);
    RMSE_mm = zeros(nC, 1);
    MaxErr_mm = zeros(nC, 1);
    RelQErr = zeros(nC, 1);

    opts.CFL = 0.4; opts.max_iter = 150000; opts.tol_y = 1e-6; opts.tol_q = 1e-6;

    fig = figure('Visible', 'off');
    for k = 1:nC
        t = read_vamonos_data(fullfile(baseDir, cases{k, 1}));
        c_names{k} = t.title;
        y_down = t.z_sec_mean_m(1); % raw Y = 0 -> x = 1.2 m (exact outlet)

        if strcmp(cases{k, 2}, 'Steady_SplitReach_Internal')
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
        RelQErr(k) = info.mass_err;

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

    T_val = table(c_names, methods, Bias_mm, MAE_mm, RMSE_mm, MaxErr_mm, RelQErr, ...
        'VariableNames', {'Test', 'Method', 'Bias_mm', 'MAE_mm', 'RMSE_mm', 'MaxErr_mm', 'RelClosure_or_OutletQ_Err'});
    writetable(T_val, fullfile(outDir, 'tables', 'experimental_validation.csv'));
    disp(T_val);
end
