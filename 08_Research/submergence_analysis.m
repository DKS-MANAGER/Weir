function submergence_analysis()
% SUBMERGENCE_ANALYSIS Compare coupled Internal-Weir FVM vs Topography FVM across tailwater.
    setup_project();
    p = parameters();
    L = 1.2; B = p.B; n = p.n;
    Q_in = 0.02907;
    dx = 0.025; x = 0:dx:L;
    x_weir = 1.2 - 0.805; % 0.395 m
    i_weir = find(x >= x_weir, 1);

    zb_flat = zeros(size(x));
    zb_topo = weir_topography(x, 0.200, 0.0, x_weir, 0.0, 0.396);
    zw = 0.200; Cd = 1.99;

    y_down_list = [0.15, 0.18, 0.21, 0.24, 0.27, 0.30];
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
        y_up_topo(k) = y_t(2);

        [y_i, ~, info_i] = solve_internal_weir_steady(x, zb_flat, B, n, Q_in, yd, i_weir, zw, Cd);
        assert(info_i.converged, 'Internal-weir FVM did not converge.');
        y_up_int(k) = y_i(2);

        [~, ~, r_vals(k)] = internal_weir(y_i(i_weir), y_i(i_weir+1), 0.0, zw, B, Cd);
    end

    T = table(y_down_list(:), y_up_topo, y_up_int, r_vals, ...
        'VariableNames', {'y_down_m', 'y_up_Topo_m', 'y_up_Internal_m', 'r_submergence'});
    outDir = fullfile(fileparts(fileparts(mfilename('fullpath'))), '09_Results');
    writetable(T, fullfile(outDir, 'tables', 'submergence_comparison.csv'));
    disp(T);

    fig = figure('Visible', 'off');
    plot(y_down_list, y_up_topo, 'o-', 'LineWidth', 1.5); hold on;
    plot(y_down_list, y_up_int, 's--', 'LineWidth', 1.5); grid on;
    xlabel('Downstream depth y_{down} (m)'); ylabel('Upstream depth y_{up} (m)');
    legend('Topography FVM (Weir 4)', 'Coupled Internal-Weir FVM (Weir 3)', 'Location', 'northwest');
    title('Coupled Internal-Weir vs Topography FVM');
    saveas(fig, fullfile(outDir, 'figures', 'fig_submergence_comparison.png'));
    close(fig);
end
