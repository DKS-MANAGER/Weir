function [y, Q, info] = solve_internal_weir_steady(x, zb, B, n, Q_in, y_down, i_weir, zw, Cd)
% SOLVE_INTERNAL_WEIR_STEADY Steady Standard-Step/GVF split-reach solver coupled
%   by an internal weir discharge relation (NOT a transient FVM solver).
%   Solves downstream reach (i_weir+1:end) from y_down via Standard Step,
%   solves upstream headwater zU from internal_weir(zU, zD, zb, zw, B, Cd) == Q_in,
%   and solves upstream reach (1:i_weir) from zU via Standard Step.

    g = 9.81; alpha = 1.0;
    y = zeros(size(x));
    Q = Q_in * ones(size(x));

    % 1. Downstream reach (i_weir+1 : end)
    [y_d, ~, ~] = standard_step(x(i_weir+1:end), zb(i_weir+1:end), Q_in, B, n, y_down, 'upstream', g, alpha);
    y(i_weir+1:end) = y_d;
    zD = y(i_weir+1) + zb(i_weir+1);

    % 2. Solve zU at weir interface from internal_weir(zU, zD, ...) == Q_in
    res = @(zU) internal_weir(zU, zD, zb(i_weir), zw, B, Cd) - Q_in;
    zU_lo = max(zw + 1e-4, zD + 1e-4);
    zU_hi = max(zw + 1.5, zD + 1.5);
    zU = fzero(res, [zU_lo, zU_hi]);
    yU = zU - zb(i_weir);

    % 3. Upstream reach (1 : i_weir)
    [y_u, ~, ~] = standard_step(x(1:i_weir), zb(1:i_weir), Q_in, B, n, yU, 'upstream', g, alpha);
    y(1:i_weir) = y_u;

    % 4. Independent closure & validity diagnostics
    [Q_weir, regime, r] = internal_weir(zU, zD, zb(i_weir), zw, B, Cd);
    info.Q_in = Q_in;
    info.Q_out = Q(end);
    info.Q_weir = Q_weir;
    info.regime = regime;
    info.r = r;
    info.root_residual = abs(Q_weir - Q_in);
    info.mass_err = info.root_residual / max(abs(Q_in), 1e-12);
    info.converged = (info.mass_err < 1e-6) && (r < 1.0) && all(isfinite(y));
end
