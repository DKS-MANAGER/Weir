function benchmark_summary()
% BENCHMARK_SUMMARY Generate single canonical table with runtime & 1D vs 2D context.
    setup_project();
    p = parameters();
    baseDir = fullfile(fileparts(fileparts(mfilename('fullpath'))), ...
        '02_Data', 'VAMONOS', 'Processed_data', 'Processed_data');
    outDir = fullfile(fileparts(fileparts(mfilename('fullpath'))), '09_Results');

    L = 1.2; dx = 0.025; x = 0:dx:L; x_weir = 0.395; i_weir = find(x >= x_weir, 1);
    opts.CFL = 0.4; opts.max_iter = 150000; opts.tol_y = 1e-6; opts.tol_q = 1e-6;

    cases = { ...
        'Weir3-Rect\W3Test1_Result.txt',      'Steady_SplitReach_Internal', 1.99; ...
        'Weir3-Rect\W3Test2_Result.txt',      'Steady_SplitReach_Internal', 1.99; ...
        'Weir4-RectSlope\W4Test1_Result.txt', '1D_SaintVenant_FVM_Topo',    0.0;  ...
        'Weir4-RectSlope\W4Test2_Result.txt', '1D_SaintVenant_FVM_Topo',    0.0   ...
    };

    nC = 4;
    names = cell(nC, 1); methods = cases(:, 2);
    MAE_mm = zeros(nC, 1); Runtime_ms = zeros(nC, 1);

    for k = 1:nC
        t = read_vamonos_data(fullfile(baseDir, cases{k, 1}));
        names{k} = t.title;
        y_down = t.z_sec_mean_m(1);
        tic;
        if strcmp(cases{k, 2}, 'Steady_SplitReach_Internal')
            [y_sv, ~, info] = solve_internal_weir_steady(x, zeros(size(x)), p.B, p.n, t.Q_m3s, y_down, i_weir, 0.200, cases{k, 3});
            zb = zeros(size(x));
        else
            zb = weir_topography(x, 0.200, 0.0, x_weir, 0.0, 0.396);
            opts.y_init = max(y_down + 0.08 - zb, 0.04);
            [y_sv, ~, info] = shallow_water(x, zb, p.B, p.n, t.Q_m3s, y_down, opts);
        end
        Runtime_ms(k) = toc * 1000.0;
        assert(info.converged);
        H_sim = interp1(x, y_sv + zb, L - t.x_long_section_m, 'linear', 'extrap');
        m = error_metrics(H_sim, t.z_sec_mean_m);
        MAE_mm(k) = m.MAE * 1000;
    end

    T = table(names, methods, MAE_mm, Runtime_ms, ...
        'VariableNames', {'Test', 'Method', 'MAE_mm', 'Runtime_ms'});
    writetable(T, fullfile(outDir, 'tables', 'canonical_summary.csv'));
    disp(T);
end
