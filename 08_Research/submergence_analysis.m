function submergence_analysis()
% SUBMERGENCE_ANALYSIS Compare Topography FVM vs Internal Weir across tailwater levels.
    setup_project();
    p = parameters();
    L = p.L; B = p.B; n = p.n; g = p.g;
    Q_in = 0.030;
    P = 0.15; Lc = 0.50; x_cs = 7.0;
    dx = 0.10; x = 0:dx:L;
    zb = weir_topography(x, P, Lc, x_cs, 0.20, 0.20);

    y_down_list = [0.08, 0.14, 0.18, 0.22, 0.26, 0.30];
    nCases = numel(y_down_list);

    y_up_fvm = zeros(nCases, 1);
    Q_int    = zeros(nCases, 1);
    Sr_vals  = zeros(nCases, 1);
    regimes  = cell(nCases, 1);

    opts.CFL = 0.4;
    opts.max_iter = 30000;
    opts.tol_y = 1e-6;
    opts.tol_q = 1e-6;

    for k = 1:nCases
        yd = y_down_list(k);
        opts.y_init = max(yd + 0.05 - zb, 0.05);
        [y_sv, ~, ~] = shallow_water(x, zb, B, n, Q_in, yd, opts);

        % Upstream headwater depth at x = 4.0 m (well upstream of weir)
        idx_u = find(x >= 4.0, 1);
        y_up_fvm(k) = y_sv(idx_u);

        Hu = y_up_fvm(k) - P;
        Hd = max(0.0, yd - P);
        [Q_int(k), regimes{k}, Sr_vals(k)] = internal_weir(Hu, Hd, B, 0.85, 0.67, [], g);
    end

    T = table(y_down_list(:), y_up_fvm, Sr_vals, regimes, Q_int, ...
        abs(Q_int - Q_in)/Q_in*100, ...
        'VariableNames', {'y_down_m', 'y_up_FVM_m', 'Sr', 'Regime', 'Q_internal_m3s', 'EQ_pct'});

    outDir = fullfile(fileparts(fileparts(mfilename('fullpath'))), '09_Results');
    writetable(T, fullfile(outDir, 'tables', 'submergence_comparison.csv'));
    disp(T);

    fig = figure('Visible', 'off');
    subplot(1,2,1);
    plot(y_down_list, y_up_fvm, 'o-', 'LineWidth', 1.5); grid on;
    xlabel('Downstream depth y_{down} (m)'); ylabel('Upstream depth y_{up} (m)');
    title('Headwater vs Tailwater (FVM Topography)');

    subplot(1,2,2);
    plot(Sr_vals, Q_int, 's-', 'LineWidth', 1.5); hold on;
    yline(Q_in, '--r', 'Q_{in}'); grid on;
    xlabel('Submergence ratio S_r'); ylabel('Internal-weir Q (m^3/s)');
    title('Internal Weir Q vs S_r');
    saveas(fig, fullfile(outDir, 'figures', 'fig_submergence_comparison.png'));
    close(fig);
end
