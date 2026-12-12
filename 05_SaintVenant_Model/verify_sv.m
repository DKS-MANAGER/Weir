function verify_sv()
% VERIFY_SV WP0 Verification:
%   1) Lake-at-rest over smooth Gaussian hump
%   2) Lake-at-rest over discontinuous vertical step (Weir-like step)
%   3) Flat-bed M1 GVF match against Standard Step
    setup_project();
    B = 0.50; n = 0.012; L = 15.0;

    % Test 1: Lake-at-rest over a smooth hump
    dx = 0.1; x = 0:dx:L;
    zb = 0.15 * exp(-((x - 7.5)/1.0).^2);
    H0 = 0.30;
    opts.y_init = H0 - zb;
    opts.q_init = zeros(size(x));
    opts.max_iter = 2000;
    [y_lar, ~, info_lar] = shallow_water(x, zb, B, n, 0.0, H0, opts);
    err_lar = max(abs((y_lar + zb) - H0));
    assert(err_lar < 1e-12, 'Smooth-hump lake-at-rest check failed.');

    % Test 2: Lake-at-rest over discontinuous vertical step (P = 0.200 m)
    zb_step = zeros(size(x));
    zb_step(x >= 7.0 & x <= 7.5) = 0.200;
    opts_step.y_init = H0 - zb_step;
    opts_step.q_init = zeros(size(x));
    opts_step.max_iter = 2000;
    [y_step, Q_step, info_step] = shallow_water(x, zb_step, B, n, 0.0, H0, opts_step);
    err_step = max(abs((y_step + zb_step) - H0));
    max_q_step = max(abs(Q_step));
    assert(err_step < 1e-12 && max_q_step < 1e-12, 'Discontinuous-step lake-at-rest check failed.');

    % Test 3: Flat-bed M1 GVF match against Standard Step (E2)
    Q_in = 0.030; y_down = 0.25;
    zb0 = zeros(size(x));
    [y_ss, ~, ~] = standard_step(x, zb0, Q_in, B, n, y_down, 'upstream', 9.81, 1.0);
    opts2.y_init = y_down * ones(size(x));
    opts2.q_init = Q_in * ones(size(x));
    opts2.max_iter = 20000;
    [y_sv, ~, info] = shallow_water(x, zb0, B, n, Q_in, y_down, opts2);
    err_gvf = max(abs(y_sv - y_ss));
    assert(info.converged, 'FVM did not converge on flat-bed M1.');
    assert(err_gvf < 5e-4, 'FVM vs Standard Step M1 mismatch.');

    fprintf('WP0 E2 PASSED:\n');
    fprintf('  Smooth hump lake-at-rest err = %.2e m (clip_vol=%.2e)\n', err_lar, info_lar.clip_vol);
    fprintf('  Discontinuous step lake-at-rest err = %.2e m, max|Q|=%.2e m3/s\n', err_step, max_q_step);
    fprintf('  Flat-bed M1 max diff = %.2e m (iter=%d, flux_mass_err=%.2e, outlet_q_err=%.2e)\n', ...
        err_gvf, info.iter, info.flux_mass_err, info.mass_err);
end
