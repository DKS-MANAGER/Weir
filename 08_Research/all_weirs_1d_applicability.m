function all_weirs_1d_applicability()
% ALL_WEIRS_1D_APPLICABILITY Compare 1D Saint-Venant FVM (using per-weir 1D
%   equivalent bed profiles over the exact 1.2 m VAMONOS window) against
%   real experimental measurements across all 18 tests (Weirs 1-9).
    setup_project();
    p = parameters();
    baseDir = fullfile(fileparts(fileparts(mfilename('fullpath'))), ...
        '02_Data', 'VAMONOS', 'Processed_data', 'Processed_data');
    outDir = fullfile(fileparts(fileparts(mfilename('fullpath'))), '09_Results');

    txtFiles = dir(fullfile(baseDir, '*', 'W*Test*_Result.txt'));
    nFiles = numel(txtFiles);

    titles = cell(nFiles, 1);
    Mean_CV_y = zeros(nFiles, 1);
    Mean_Std_mm = zeros(nFiles, 1);
    Bias_mm = zeros(nFiles, 1);
    MAE_mm = zeros(nFiles, 1);
    RMSE_mm = zeros(nFiles, 1);
    MaxErr_mm = zeros(nFiles, 1);
    OutletQErr = zeros(nFiles, 1);

    L = 1.2; dx = 0.025;
    x = 0:dx:L;
    opts.CFL = 0.4; opts.max_iter = 100000; opts.tol_y = 1e-6; opts.tol_q = 1e-6;

    for k = 1:nFiles
        fp = fullfile(txtFiles(k).folder, txtFiles(k).name);
        t = read_vamonos_data(fp);
        titles{k} = t.title;
        Mean_CV_y(k) = mean(t.CV_y);
        Mean_Std_mm(k) = mean(t.z_sec_std_m) * 1000.0;

        % Determine weir number (1..9) from filename
        tok = regexp(txtFiles(k).name, 'W(\d+)Test', 'tokens', 'once');
        w_id = str2double(tok{1});
        zb = get_1d_equiv_bed(x, w_id);

        y_down = t.z_sec_mean_m(1); % raw Y = 0 -> x = 1.2 m (exact outlet)
        opts.y_init = max(y_down + 0.08 - zb, 0.04);
        [y_sv, ~, info] = shallow_water(x, zb, p.B, p.n, t.Q_m3s, y_down, opts);
        assert(info.converged, 'Solver did not converge for %s', t.title);

        x_meas = L - t.x_long_section_m;
        H_sim = interp1(x, y_sv + zb, x_meas, 'linear', 'extrap');
        m = error_metrics(H_sim, t.z_sec_mean_m);

        Bias_mm(k) = mean(H_sim(:) - t.z_sec_mean_m(:)) * 1000;
        MAE_mm(k) = m.MAE * 1000;
        RMSE_mm(k) = m.RMSE * 1000;
        MaxErr_mm(k) = m.MaxErr * 1000;
        OutletQErr(k) = info.mass_err;
    end

    T = table(titles, Mean_CV_y, Mean_Std_mm, Bias_mm, MAE_mm, RMSE_mm, MaxErr_mm, OutletQErr, ...
        'VariableNames', {'Test', 'Mean_CV_y', 'Mean_Std_mm', 'Bias_mm', 'MAE_mm', 'RMSE_mm', 'MaxErr_mm', 'OutletQErr'});
    writetable(T, fullfile(outDir, 'tables', 'all_weirs_1d_applicability.csv'));
    disp(T);

    fig = figure('Visible', 'off');
    scatter(Mean_CV_y, MAE_mm, 55, 'filled'); grid on;
    xlabel('Mean Transverse CV_y (-)');
    ylabel('1D FVM Profile MAE (mm)');
    title('1D FVM Error vs Transverse Non-Uniformity (Weirs 1-9, 1.2 m Window)');
    saveas(fig, fullfile(outDir, 'figures', 'fig_applicability_cv_vs_mae.png'));
    close(fig);
end

function zb = get_1d_equiv_bed(x, w_id)
% Width-averaged 1D equivalent bed profile (P = 0.200 m) in solver coordinates x = 1.2 - X_raw
    P = 0.200;
    switch w_id
        case 1 % Duckbill: X_raw 955 -> 455 mm (x = 0.245 -> 0.745 m)
            zb = weir_topography(x, P, 0.0, 0.245, 0.0, 0.500);
        case 2 % DoubleRect: two half-width steps at X_raw 1005 & 505 mm (x = 0.195 & 0.695 m)
            zb = weir_topography(x, P, 0.500, 0.195, 0.0, 0.0);
        case 3 % Rect: thin plate at X_raw = 805 mm (x = 0.395 m)
            zb = weir_topography(x, P, 0.003, 0.395, 0.0, 0.0);
        case 4 % RectSlope: vertical at x = 0.395 m, downstream slope 0.396 m
            zb = weir_topography(x, P, 0.0, 0.395, 0.0, 0.396);
        case 5 % Diag30: X_raw 893.7 -> 605 mm (x = 0.306 -> 0.595 m)
            zb = weir_topography(x, P, 0.0, 0.306, 0.0, 0.289);
        case 6 % Diag45: X_raw 1055 -> 555 mm (x = 0.145 -> 0.645 m)
            zb = weir_topography(x, P, 0.0, 0.145, 0.0, 0.500);
        case 7 % Diag60: X_raw ~1200 -> 372 mm (x = 0.050 -> 0.828 m)
            zb = weir_topography(x, P, 0.0, 0.050, 0.0, 0.778);
        case 8 % Diag30Slope: Diag30 + downstream slope
            zb = weir_topography(x, P, 0.0, 0.306, 0.0, 0.489);
        case 9 % Diag45Slope: Diag45 + downstream slope
            zb = weir_topography(x, P, 0.0, 0.145, 0.0, 0.650);
        otherwise
            error('Unknown weir ID %d', w_id);
    end
end
