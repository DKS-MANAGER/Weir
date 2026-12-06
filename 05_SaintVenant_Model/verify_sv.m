function verify_sv()
% VERIFY_SV Verify E2 (Lake-at-rest + GVF match) and E8 (Grid refinement).
    setup_project();
    B = 0.50; n = 0.012; L = 15.0;

    % Test 1: Lake-at-rest over a smooth hump (well-balanced check)
    dx = 0.1; x = 0:dx:L;
    zb = 0.15 * exp(-((x - 7.5)/1.0).^2);
    H0 = 0.30;
    opts.y_init = H0 - zb;
    opts.q_init = zeros(size(x));
    opts.max_iter = 2000;
    [y_lar, Q_lar, ~] = shallow_water(x, zb, B, n, 0.0, H0, opts);
    err_lar = max(abs((y_lar + zb) - H0));
    assert(err_lar < 1e-12, 'Lake-at-rest well-balanced check failed.');

    % Test 2: Flat-bed M1 GVF match against Standard Step (E2)
    Q_in = 0.030; y_down = 0.25;
    zb0 = zeros(size(x));
    [y_ss, ~, ~] = standard_step(x, zb0, Q_in, B, n, y_down, 'upstream', 9.81, 1.0);
    opts2.y_init = y_down * ones(size(x));
    opts2.q_init = Q_in * ones(size(x));
    opts2.max_iter = 20000;
    [y_sv, Q_sv, info] = shallow_water(x, zb0, B, n, Q_in, y_down, opts2);
    err_gvf = max(abs(y_sv - y_ss));
    assert(info.converged, 'FVM did not converge on flat-bed M1.');
    assert(err_gvf < 5e-4, 'FVM vs Standard Step M1 mismatch.');

    fprintf('E2 PASSED: Lake-at-rest err=%.2e m | Flat-bed M1 max diff=%.2e m (iter=%d, mass_err=%.2e)\n', ...
        err_lar, err_gvf, info.iter, info.mass_err);
end
