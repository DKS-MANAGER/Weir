function geometry_comparison()
% GEOMETRY_COMPARISON E7: Compare broad-crested vs short-crested & sloped weirs.
    setup_project();
    p = parameters();
    Q_in = 0.030; y_down = 0.22;
    dx = 0.10; x = 0:dx:p.L;
    opts.CFL = 0.4; opts.max_iter = 30000; opts.tol_y = 1e-6; opts.tol_q = 1e-6;

    % Case 1: Broad-crested (P=0.15, Lc=0.50, vertical faces)
    zb1 = weir_topography(x, 0.15, 0.50, 7.0, 0.0, 0.0);
    [y1, ~, ~] = shallow_water(x, zb1, p.B, p.n, Q_in, y_down, opts);

    % Case 2: Trapezoidal broad-crested (P=0.15, Lc=0.50, 0.20 m ramps)
    zb2 = weir_topography(x, 0.15, 0.50, 7.0, 0.20, 0.20);
    [y2, ~, ~] = shallow_water(x, zb2, p.B, p.n, Q_in, y_down, opts);

    % Case 3: Short-crested / triangular-like (P=0.15, Lc=0.10, 0.30 m ramps)
    zb3 = weir_topography(x, 0.15, 0.10, 7.2, 0.30, 0.30);
    [y3, ~, ~] = shallow_water(x, zb3, p.B, p.n, Q_in, y_down, opts);

    idx_u = find(x >= 4.0, 1);
    T = table({'BroadCrested_Rect'; 'BroadCrested_Trap'; 'ShortCrested_Tri'}, ...
        [y1(idx_u); y2(idx_u); y3(idx_u)], ...
        'VariableNames', {'Geometry', 'y_up_m'});

    outDir = fullfile(fileparts(fileparts(mfilename('fullpath'))), '09_Results');
    writetable(T, fullfile(outDir, 'tables', 'geometry_comparison.csv'));
    disp(T);

    fig = figure('Visible', 'off');
    plot(x, y1 + zb1, 'b-', 'LineWidth', 1.5); hold on;
    plot(x, y2 + zb2, 'r--', 'LineWidth', 1.5);
    plot(x, y3 + zb3, 'g-.', 'LineWidth', 1.5);
    plot(x, zb2, 'k-', 'LineWidth', 1.2);
    grid on; xlabel('x (m)'); ylabel('Water surface elevation (m)');
    legend('Broad-Crested (Rect)', 'Broad-Crested (Trap)', 'Short-Crested (Tri)', 'Bed (Trap)', 'Location', 'best');
    title('Water-Surface Profiles Across Weir Geometries');
    saveas(fig, fullfile(outDir, 'figures', 'fig_geometry_comparison.png'));
    close(fig);
end
