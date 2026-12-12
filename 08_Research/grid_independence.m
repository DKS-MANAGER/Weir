function grid_independence()
% GRID_INDEPENDENCE E8: Mesh-aligned full-profile GCI on Weir 4 (x_weir = 0.395 m).
    setup_project();
    p = parameters();
    L = 1.2; Q_in = 0.02803; y_down = 0.14696;
    x_weir = 0.395;

    % Uniform grids where dx divides 1.200 m; at dx=0.005, x_weir=0.395 is exact
    dx_list = [0.020, 0.010, 0.005];
    x_ref = 0:0.005:L;
    y_cell = cell(numel(dx_list), 1);
    y_probe = zeros(numel(dx_list), 1);

    for k = 1:numel(dx_list)
        dx = dx_list(k);
        x = 0:dx:L;
        zb = weir_topography(x, 0.200, 0.0, x_weir, 0.0, 0.396);
        opts.CFL = 0.4; opts.max_iter = 120000; opts.tol_y = 1e-6; opts.tol_q = 1e-6;
        opts.y_init = max(y_down + 0.08 - zb, 0.04);
        [y_sv, ~, info] = shallow_water(x, zb, p.B, p.n, Q_in, y_down, opts);
        assert(info.converged, 'Grid independence run did not converge at dx=%.4f', dx);
        y_cell{k} = interp1(x, y_sv, x_ref, 'linear');
        y_probe(k) = interp1(x, y_sv, 0.10, 'linear');
    end

    l2_coarse_med = sqrt(mean((y_cell{1} - y_cell{2}).^2)) * 1000;
    l2_med_fine   = sqrt(mean((y_cell{2} - y_cell{3}).^2)) * 1000;
    p_obs = log(l2_coarse_med / max(l2_med_fine, 1e-12)) / log(2);
    gci_fine_mm = 1.25 * l2_med_fine / max(2^p_obs - 1, 0.1);

    T = table(dx_list(:), y_probe(:), [NaN; l2_coarse_med; l2_med_fine], ...
        'VariableNames', {'dx_m', 'y_probe_010_m', 'L2_diff_mm'});
    outDir = fullfile(fileparts(fileparts(mfilename('fullpath'))), '09_Results', 'tables');
    writetable(T, fullfile(outDir, 'grid_independence.csv'));
    disp(T);
    fprintf('Observed order p=%.2f | Fine-grid GCI=%.2f mm\n', p_obs, gci_fine_mm);
end
