function sensitivity_analysis()
% SENSITIVITY_ANALYSIS E6: Manning's n sensitivity on upstream headwater.
    setup_project();
    p = parameters();
    Q_in = 0.030; y_down = 0.22;
    dx = 0.10; x = 0:dx:p.L;
    zb = weir_topography(x, 0.15, 0.50, 7.0, 0.20, 0.20);

    n_list = [0.010, 0.012, 0.015];
    y_up = zeros(size(n_list));

    for k = 1:numel(n_list)
        opts.CFL = 0.4; opts.max_iter = 30000; opts.tol_y = 1e-6; opts.tol_q = 1e-6;
        [y_sv, ~, ~] = shallow_water(x, zb, p.B, n_list(k), Q_in, y_down, opts);
        y_up(k) = y_sv(find(x >= 4.0, 1));
    end

    T = table(n_list(:), y_up(:), 'VariableNames', {'Manning_n', 'y_up_m'});
    outDir = fullfile(fileparts(fileparts(mfilename('fullpath'))), '09_Results', 'tables');
    writetable(T, fullfile(outDir, 'manning_sensitivity.csv'));
    disp(T);
end
