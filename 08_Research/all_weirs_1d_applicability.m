function all_weirs_1d_applicability()
% ALL_WEIRS_1D_APPLICABILITY Run 1D FVM across all 18 VAMONOS tests (Weirs 1-9)
%   and correlate transverse non-uniformity (Mean_CV_y) with 1D profile MAE.
    setup_project();
    p = parameters();
    baseDir = fullfile(fileparts(fileparts(mfilename('fullpath'))), ...
        '02_Data', 'VAMONOS', 'Processed_data', 'Processed_data');
    outDir = fullfile(fileparts(fileparts(mfilename('fullpath'))), '09_Results');

    txtFiles = dir(fullfile(baseDir, '*', 'W*Test*_Result.txt'));
    nFiles = numel(txtFiles);

    titles = cell(nFiles, 1);
    Mean_CV_y = zeros(nFiles, 1);
    Bias_mm = zeros(nFiles, 1);
    MAE_mm = zeros(nFiles, 1);
    RMSE_mm = zeros(nFiles, 1);
    MaxErr_mm = zeros(nFiles, 1);

    dx = 0.025;
    x = 0:dx:p.L;
    x_weir = 7.0;
    zb = weir_topography(x, 0.200, 0.003, x_weir, 0.0, 0.0);
    opts.CFL = 0.4; opts.max_iter = 60000; opts.tol_y = 1e-6; opts.tol_q = 1e-6;

    for k = 1:nFiles
        fp = fullfile(txtFiles(k).folder, txtFiles(k).name);
        t = read_vamonos_data(fp);
        titles{k} = t.title;
        Mean_CV_y(k) = mean(t.CV_y);

        y_down = t.z_sec_mean_m(1);
        opts.y_init = max(y_down + 0.05 - zb, 0.04);
        [y_sv, ~, info] = shallow_water(x, zb, p.B, p.n, t.Q_m3s, y_down, opts);
        assert(info.converged, 'Solver did not converge for %s', t.title);

        x_meas = x_weir + (0.805 - t.x_long_section_m);
        H_sim = interp1(x, y_sv + zb, x_meas, 'linear', 'extrap');
        m = error_metrics(H_sim, t.z_sec_mean_m);

        Bias_mm(k) = mean(H_sim(:) - t.z_sec_mean_m(:)) * 1000;
        MAE_mm(k) = m.MAE * 1000;
        RMSE_mm(k) = m.RMSE * 1000;
        MaxErr_mm(k) = m.MaxErr * 1000;
    end

    T = table(titles, Mean_CV_y, Bias_mm, MAE_mm, RMSE_mm, MaxErr_mm, ...
        'VariableNames', {'Test', 'Mean_CV_y', 'Bias_mm', 'MAE_mm', 'RMSE_mm', 'MaxErr_mm'});
    writetable(T, fullfile(outDir, 'tables', 'all_weirs_1d_applicability.csv'));
    disp(T);

    fig = figure('Visible', 'off');
    scatter(Mean_CV_y, MAE_mm, 50, 'filled'); grid on;
    xlabel('Mean Transverse CV_y (-)');
    ylabel('1D FVM Profile MAE (mm)');
    title('1D Applicability: Transverse Non-Uniformity vs Profile Error (Weirs 1-9)');
    saveas(fig, fullfile(outDir, 'figures', 'fig_applicability_cv_vs_mae.png'));
    close(fig);
end
