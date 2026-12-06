function grid_independence()
% GRID_INDEPENDENCE E8: Grid refinement study for Topography FVM weir model.
    setup_project();
    p = parameters();
    Q_in = 0.030; y_down = 0.22;
    P = 0.15; Lc = 0.50; x_cs = 7.0;

    dx_list = [0.20, 0.10, 0.05];
    y_up = zeros(size(dx_list));

    for k = 1:numel(dx_list)
        dx = dx_list(k);
        x = 0:dx:p.L;
        zb = weir_topography(x, P, Lc, x_cs, 0.20, 0.20);
        opts.CFL = 0.4; opts.max_iter = 40000; opts.tol_y = 1e-6; opts.tol_q = 1e-6;
        [y_sv, ~, ~] = shallow_water(x, zb, p.B, p.n, Q_in, y_down, opts);
        y_up(k) = y_sv(find(x >= 4.0, 1));
    end

    T = table(dx_list(:), y_up(:), 'VariableNames', {'dx_m', 'y_up_m'});
    outDir = fullfile(fileparts(fileparts(mfilename('fullpath'))), '09_Results', 'tables');
    writetable(T, fullfile(outDir, 'grid_independence.csv'));
    disp(T);
end
