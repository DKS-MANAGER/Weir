function [y, Q, info] = shallow_water(x, zb, B, n, Q_in, y_down, opts)
% SHALLOW_WATER 1D Saint-Venant FVM solver (HLL + hydrostatic reconstruction).
%   [y, Q, info] = shallow_water(x, zb, B, n, Q_in, y_down, opts)
%   Marches in pseudo-time until steady state or max_iter.

    if nargin < 7, opts = struct(); end
    g        = get_opt(opts, 'g', 9.81);
    CFL      = get_opt(opts, 'CFL', 0.4);
    max_iter = get_opt(opts, 'max_iter', 50000);
    tol_y    = get_opt(opts, 'tol_y', 1e-7);
    tol_q    = get_opt(opts, 'tol_q', 1e-7);
    y_init   = get_opt(opts, 'y_init', max(y_down - zb, 0.05));
    q_init   = get_opt(opts, 'q_init', Q_in * ones(size(x)));

    N = numel(x);
    dx = x(2) - x(1);
    y = y_init(:)';
    Q = q_init(:)';
    zb = zb(:)';
    A = B * y;

    t = 0;
    converged = false;
    clip_vol = 0.0;
    flux_mass_err = NaN;
    for iter = 1:max_iter
        V = Q ./ max(A, B * 1e-6);
        c = sqrt(g * max(y, 0));
        max_spd = max(abs(V) + c);
        dt = CFL * dx / max(max_spd, 1e-6);

        % Ghost cells for boundary conditions
        % Upstream: prescribed Q_in, zero-gradient depth
        y_ext = [y(1), y, y_down];
        q_ext = [Q_in, Q, Q(end)];
        zb_ext = [zb(1), zb, zb(end)];

        % Hydrostatic reconstruction at interfaces i+1/2 (N+1 interfaces)
        zb_int = max(zb_ext(1:end-1), zb_ext(2:end));
        yL_rec = max(0, y_ext(1:end-1) + zb_ext(1:end-1) - zb_int);
        yR_rec = max(0, y_ext(2:end)   + zb_ext(2:end)   - zb_int);

        VL_ext = q_ext(1:end-1) ./ max(B * y_ext(1:end-1), B * 1e-6);
        VR_ext = q_ext(2:end)   ./ max(B * y_ext(2:end),   B * 1e-6);
        qL_rec = B * yL_rec .* VL_ext;
        qR_rec = B * yR_rec .* VR_ext;

        F = hll_flux(yL_rec, qL_rec, yR_rec, qR_rec, B, g);

        % Well-balanced bed-slope pressure terms
        pL = 0.5 * g * B * yL_rec(2:end).^2   - 0.5 * g * B * y.^2;
        pR = 0.5 * g * B * y.^2               - 0.5 * g * B * yR_rec(1:end-1).^2;
        S_bed = pL + pR;

        % Manning friction (semi-implicit for stability)
        Rh = (B * y) ./ (B + 2 * y);
        Sf_coeff = (g * n^2 .* abs(Q)) ./ (max(A, B*1e-6) .* max(Rh, 1e-6).^(4/3));

        A_new = A - (dt / dx) * (F(1, 2:end) - F(1, 1:end-1));
        Q_rhs = Q - (dt / dx) * (F(2, 2:end) - F(2, 1:end-1)) + (dt / dx) * S_bed;
        Q_new = Q_rhs ./ (1 + dt * Sf_coeff);

        y_raw = A_new / B;
        clipped = max(1e-6 - y_raw, 0.0);
        clip_vol = clip_vol + sum(clipped) * B * dx;
        y_new = max(y_raw, 1e-6);
        A_new = B * y_new;

        dy_max = max(abs(y_new - y));
        dq_max = max(abs(Q_new - Q));
        flux_mass_err = abs(F(1, end) - F(1, 1)) / max(abs(Q_in), 1e-12);

        y = y_new;
        Q = Q_new;
        A = A_new;
        t = t + dt;

        if dy_max < tol_y && dq_max < tol_q && iter > 50
            converged = (Q_in == 0) || (flux_mass_err < 1e-2);
            break;
        end
    end

    info.converged = converged;
    info.iter = iter;
    info.t = t;
    info.flux_mass_err = flux_mass_err;
    info.clip_vol = clip_vol;
    info.mass_err = abs(Q(end) - Q_in) / max(abs(Q_in), 1e-12);
end

function v = get_opt(s, name, default)
    if isfield(s, name), v = s.(name); else, v = default; end
end
