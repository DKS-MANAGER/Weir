function verify_gvf()
% VERIFY_GVF Verify E1: Standard Step Method on M1 backwater & uniform flow.
    setup_project();
    g = 9.81; B = 0.50; n = 0.012; Q = 0.030;
    L = 15.0; dx = 0.25;
    x = 0:dx:L;

    % Test 1: Uniform flow on sloped channel (S0 = 0.001)
    S0 = 0.001;
    zb = -S0 * x;
    yn = normal_depth(Q, B, n, S0);
    [y_uni, ~, ~] = standard_step(x, zb, Q, B, n, yn, 'upstream', g, 1.0);
    err_uni = max(abs(y_uni - yn));
    assert(err_uni < 1e-10, 'Uniform flow Standard Step check failed.');

    % Test 2: M1 backwater profile on horizontal flume (S0 = 0, VAMONOS-like)
    zb0 = zeros(size(x));
    y_down = 0.25; % subcritical tailwater > yc
    [y_m1, ~, Fr_m1] = standard_step(x, zb0, Q, B, n, y_down, 'upstream', g, 1.0);
    assert(all(Fr_m1 < 1.0), 'M1 profile should remain subcritical.');
    assert(y_m1(1) > y_m1(end), 'M1 backwater depth must increase upstream on flat bed.');

    fprintf('E1 PASSED: Uniform max err=%.2e m | M1 y(0)=%.4f m -> y(L)=%.4f m (max Fr=%.3f)\n', ...
        err_uni, y_m1(1), y_m1(end), max(Fr_m1));
end
