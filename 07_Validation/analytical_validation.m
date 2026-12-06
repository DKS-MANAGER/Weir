function analytical_validation()
% ANALYTICAL_VALIDATION Verify E0: basic hydraulics & Manning uniform flow.
    setup_project();
    g = 9.81; B = 0.50; n = 0.012; S0 = 0.001; Q = 0.030;

    yc = critical_depth(Q, B, g);
    [Ec, Frc] = specific_energy(Q, yc, B, g, 1.0);
    assert(abs(Frc - 1.0) < 1e-12, 'Critical Froude number check failed.');
    assert(abs(Ec - 1.5*yc) < 1e-12, 'Critical specific energy Ec = 1.5*yc check failed.');

    yn = normal_depth(Q, B, n, S0);
    Sf = manning_friction(Q, yn, B, n);
    assert(abs(Sf - S0) < 1e-10, 'Uniform flow Sf == S0 check failed.');

    fprintf('E0 PASSED: yc=%.6f m (Frc=%.6f), yn=%.6f m (Sf=%.6f == S0=%.6f)\n', ...
        yc, Frc, yn, Sf, S0);
end
