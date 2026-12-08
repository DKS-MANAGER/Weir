function submergence_analysis()
% SUBMERGENCE_ANALYSIS Controlled same-geometry comparison on Weir 4 (RectSlope):
%   Topography FVM (shallow_water) vs Steady Split-Reach Internal Weir (Cd = 2.13).
%   Restricted to admissible submergence ratios r < 1.
    setup_project();
    p = parameters();
    L = 1.2; B = p.B; n = p.n;
    Q_in = 0.02829; % Weir 4 experimental discharge
    dx = 0.025; x = 0:dx:L;
    x_weir = 1.2 - 0.805; % 0.395 m
    i_weir = find(x >= x_weir, 1);

    zb_flat = zeros(size(x));
    zb_topo = weir_topography(x, 0.200, 0.0, x_weir, 0.0, 0.396);
    zw = 0.200; Cd = 2.13; % Garcia-Alen et al. (2021) Table 2 for Weir 4

    y_down_list = [0.15, 0.17, 0.19, 0.21, 0.23];
    nCases = numel(y_down_list);
    y_up_topo = zeros(nCases, 1);
    y_up_int  = zeros(nCases, 1);
    r_vals    = zeros(nCases, 1);

    opts.CFL = 0.4; opts.max_iter = 60000; opts.tol_y = 1e-6; opts.tol_q = 1e-6;

    for k = 1:nCases
        yd = y_down_list(k);
        opts.y_init = max(yd + 0.08 - zb_topo, 0.05);
        [y_t, ~, info_t] = shallow_water(x, zb_topo, B, n, Q_in, yd, opts);
        assert(info_t.converged, 'Topography FVM did not converge.');
        y_up_topo(k) = interp1(x, y_t, 0.10, 'linear');

        [y_i, ~, info_i] = solve_internal_weir_steady(x, zb_flat, B, n, Q_in, yd, i_weir, zw, Cd);
        assert(info_i.converged, 'Internal-weir steady solver failed or r >= 1 (r=%.3f).', info_i.r);
        y_up_int(k) = interp1(x, y_i, 0.10, 'linear');
        r_vals(k) = info_i.r;
    end

    T = table(y_down_list(:), y_up_topo, y_up_int, r_vals, ...
        'VariableNames', {'y_down_m', 'y_up_TopoFVM_m', 'y_up_InternalSteady_m', 'r_submergence'});
    outDir = fullfile(fileparts(fileparts(mfilename('fullpath'))), '09_Results');
    writetable(T, fullfile(outDir, 'tables', 'submergence_comparison.csv'));
    disp(T);

    fig = figure('Visible', 'off');
    plot(y_down_list, y_up_topo, 'o-', 'LineWidth', 1.5); hold on;
    plot(y_down_list, y_up_int, 's--', 'LineWidth', 1.5); grid on;
    xlabel('Downstream depth y_{down} (m)'); ylabel('Upstream depth at x=0.10 m (m)');
    legend('Topography FVM (Weir 4)', 'Steady Internal-Weir (Weir 4, Cd=2.13)', 'Location', 'northwest');
    title('Controlled Same-Geometry Comparison (Weir 4, r < 1)');
    saveas(fig, fullfile(outDir, 'figures', 'fig_submergence_comparison.png'));
    close(fig);
end
