function experimental_validation()
% EXPERIMENTAL_VALIDATION Validate 1D models against VAMONOS v3 dataset.
    setup_project();
    p = parameters();
    baseDir = fullfile(fileparts(fileparts(mfilename('fullpath'))), ...
        '02_Data', 'VAMONOS', 'Processed_data', 'Processed_data');
    outDir = fullfile(fileparts(fileparts(mfilename('fullpath'))), '09_Results');

    % 1. Summarize all 18 detailed VAMONOS tests (9 geometries x 2 tests)
    txtFiles = dir(fullfile(baseDir, '*', 'W*Test*_Result.txt'));
    nFiles = numel(txtFiles);
    titles = cell(nFiles, 1);
    Q_all = zeros(nFiles, 1);
    Y0_all = zeros(nFiles, 1);
    CV_mean = zeros(nFiles, 1);
    CV_max = zeros(nFiles, 1);

    for k = 1:nFiles
        fp = fullfile(txtFiles(k).folder, txtFiles(k).name);
        t = read_vamonos_data(fp);
        titles{k} = t.title;
        Q_all(k) = t.Q_m3s;
        Y0_all(k) = t.Y0_level_m;
        CV_mean(k) = mean(t.CV_y);
        CV_max(k) = max(t.CV_y);
    end

    T_all = table(titles, Q_all, Y0_all, CV_mean, CV_max, ...
        'VariableNames', {'Test', 'Q_m3s', 'Y0_m', 'Mean_CV_y', 'Max_CV_y'});
    writetable(T_all, fullfile(outDir, 'tables', 'vamonos_all_tests_summary.csv'));
    disp(T_all);

    % 2. 1D FVM validation on symmetric 1D-suitable weirs (Weir3-Rect & Weir4-RectSlope)
    cases = { ...
        'Weir3-Rect\W3Test1_Result.txt',      0.15, 0.50, 0.0,  0.0; ...
        'Weir3-Rect\W3Test2_Result.txt',      0.15, 0.50, 0.0,  0.0; ...
        'Weir4-RectSlope\W4Test1_Result.txt', 0.15, 0.50, 0.30, 0.30; ...
        'Weir4-RectSlope\W4Test2_Result.txt', 0.15, 0.50, 0.30, 0.30  ...
    };

    nC = size(cases, 1);
    c_names = cell(nC, 1);
    MAE_mm = zeros(nC, 1);
    RMSE_mm = zeros(nC, 1);
    MaxErr_mm = zeros(nC, 1);

    dx = 0.05;
    x = 0:dx:p.L;
    opts.CFL = 0.4; opts.max_iter = 30000; opts.tol_y = 1e-6; opts.tol_q = 1e-6;

    fig = figure('Visible', 'off');
    for k = 1:nC
        t = read_vamonos_data(fullfile(baseDir, cases{k, 1}));
        c_names{k} = t.title;
        P = cases{k, 2}; Lc = cases{k, 3}; sU = cases{k, 4}; sD = cases{k, 5};
        zb = weir_topography(x, P, Lc, 7.0, sU, sD);

        % Map VAMONOS longitudinal coordinate (centered near weir) to flume x
        y_down = min(t.z_sec_mean_m(end), max(t.z_sec_mean_m));
        opts.y_init = max(y_down + 0.02 - zb, 0.04);
        [y_sv, ~, ~] = shallow_water(x, zb, p.B, p.n, t.Q_m3s, y_down, opts);

        % Align measured y_sec_m relative to weir start (x_cs = 7.0 m)
        x_meas = 7.0 + t.y_sec_m;
        H_sim = interp1(x, y_sv + zb, x_meas, 'linear', 'extrap');
        m = error_metrics(H_sim, t.z_sec_mean_m);
        MAE_mm(k) = m.MAE * 1000;
        RMSE_mm(k) = m.RMSE * 1000;
        MaxErr_mm(k) = m.MaxErr * 1000;

        subplot(2, 2, k);
        plot(x, y_sv + zb, 'b-', 'LineWidth', 1.4); hold on;
        plot(x_meas, t.z_sec_mean_m, 'ro', 'MarkerSize', 4);
        plot(x, zb, 'k-', 'LineWidth', 1.0);
        xlim([5.5, 9.5]); grid on;
        title(sprintf('%s (MAE=%.1f mm)', t.title, MAE_mm(k)), 'FontSize', 9);
        xlabel('x (m)'); ylabel('Elevation (m)');
    end
    saveas(fig, fullfile(outDir, 'figures', 'fig_vamonos_validation.png'));
    close(fig);

    T_val = table(c_names, MAE_mm, RMSE_mm, MaxErr_mm, ...
        'VariableNames', {'Test', 'MAE_mm', 'RMSE_mm', 'MaxErr_mm'});
    writetable(T_val, fullfile(outDir, 'tables', 'experimental_validation.csv'));
    disp(T_val);
end
