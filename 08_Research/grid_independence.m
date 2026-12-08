function grid_independence()
% GRID_INDEPENDENCE E8: Grid & CFL sensitivity on actual Weir 4 VAMONOS geometry
%   sampled at a fixed physical probe location x_probe = 0.10 m.
    setup_project();
    p = parameters();
    L = 1.2; Q_in = 0.02803; y_down = 0.14696;
    x_weir = 1.2 - 0.805;
    x_probe = 0.10; % Fixed physical station upstream of weir

    dx_list = [0.05, 0.025, 0.0125];
    y_up = zeros(size(dx_list));

    for k = 1:numel(dx_list)
        dx = dx_list(k);
        x = 0:dx:L;
        zb = weir_topography(x, 0.200, 0.0, x_weir, 0.0, 0.396);
        opts.CFL = 0.4; opts.max_iter = 80000; opts.tol_y = 1e-6; opts.tol_q = 1e-6;
        opts.y_init = max(y_down + 0.08 - zb, 0.04);
        [y_sv, ~, info] = shallow_water(x, zb, p.B, p.n, Q_in, y_down, opts);
        assert(info.converged, 'Grid independence run did not converge at dx=%.4f', dx);
        y_up(k) = interp1(x, y_sv, x_probe, 'linear');
    end

    cfl_list = [0.2, 0.4, 0.5];
    y_up_cfl = zeros(size(cfl_list));
    x = 0:0.025:L;
    zb = weir_topography(x, 0.200, 0.0, x_weir, 0.0, 0.396);
    for k = 1:numel(cfl_list)
        opts.CFL = cfl_list(k); opts.max_iter = 80000; opts.tol_y = 1e-6; opts.tol_q = 1e-6;
        opts.y_init = max(y_down + 0.08 - zb, 0.04);
        [y_sv, ~, info] = shallow_water(x, zb, p.B, p.n, Q_in, y_down, opts);
        assert(info.converged, 'CFL run did not converge at CFL=%.2f', cfl_list(k));
        y_up_cfl(k) = interp1(x, y_sv, x_probe, 'linear');
    end

    T = table(dx_list(:), y_up(:), 'VariableNames', {'dx_m', 'y_up_at_x010_m'});
    outDir = fullfile(fileparts(fileparts(mfilename('fullpath'))), '09_Results', 'tables');
    writetable(T, fullfile(outDir, 'grid_independence.csv'));
    disp(T);
    fprintf('CFL sensitivity at x=0.10 m (0.2, 0.4, 0.5): %.6f, %.6f, %.6f m\n', y_up_cfl);
end
