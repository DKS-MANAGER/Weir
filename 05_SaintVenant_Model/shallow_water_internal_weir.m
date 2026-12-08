function [y, Q, info] = shallow_water_internal_weir(x, zb, B, n, Q_in, y_down, i_weir, zw, Cd, opts)
% SHALLOW_WATER_INTERNAL_WEIR 1D Saint-Venant FVM with coupled internal weir.
%   Couples upstream reach (1:i_weir) and downstream reach (i_weir+1:end) via
%   Garcia-Alen et al. (2021) internal discharge Q_w at interface i_weir+1/2.

    if nargin < 10, opts = struct(); end
    g        = get_opt(opts, 'g', 9.81);
    CFL      = get_opt(opts, 'CFL', 0.4);
    max_iter = get_opt(opts, 'max_iter', 60000);
    tol_y    = get_opt(opts, 'tol_y', 1e-6);
    tol_q    = get_opt(opts, 'tol_q', 1e-6);
    y_init   = get_opt(opts, 'y_init', max(y_down - zb, 0.05));
    q_init   = get_opt(opts, 'q_init', Q_in * ones(size(x)));

    dx = x(2) - x(1);
    y = y_init(:)';
    Q = q_init(:)';
    zb = zb(:)';
    A = B * y;

    t = 0;
    converged = false;
    Q_w_prev = Q_in;
    for iter = 1:max_iter
        V = Q ./ max(A, B * 1e-6);
        c = sqrt(g * max(y, 0));
        dt = CFL * dx / max(max(abs(V) + c), 1e-6);

        y_ext = [y(1), y, y_down];
        q_ext = [Q_in, Q, Q(end)];
        zb_ext = [zb(1), zb, zb(end)];

        zb_int = max(zb_ext(1:end-1), zb_ext(2:end));
        yL_rec = max(0, y_ext(1:end-1) + zb_ext(1:end-1) - zb_int);
        yR_rec = max(0, y_ext(2:end)   + zb_ext(2:end)   - zb_int);

        VL_ext = q_ext(1:end-1) ./ max(B * y_ext(1:end-1), B * 1e-6);
        VR_ext = q_ext(2:end)   ./ max(B * y_ext(2:end),   B * 1e-6);
        qL_rec = B * yL_rec .* VL_ext;
        qR_rec = B * yR_rec .* VR_ext;

        F = hll_flux(yL_rec, qL_rec, yR_rec, qR_rec, B, g);

        % Coupled internal weir at interface (i_weir + 1):
        % Weir plate absorbs pressure jump; mass flux Q_w is conserved across interface.
        zU = y(i_weir) + zb(i_weir);
        zD = y(i_weir + 1) + zb(i_weir + 1);
        [Q_w, ~, ~] = internal_weir(zU, zD, zb(i_weir), zw, B, Cd);

        F_mass = F(1, :);
        F_mass(i_weir + 1) = Q_w;

        F_mom_L = F(2, 1:end-1);
        F_mom_R = F(2, 2:end);
        % Upstream cell i_weir sees outflow Q_w with its own depth y(i_weir)
        F_mom_R(i_weir)     = Q_w^2 / max(B * y(i_weir), B * 1e-6)     + 0.5 * g * B * y(i_weir)^2;
        % Downstream cell i_weir+1 sees inflow Q_w with its own depth y(i_weir+1)
        F_mom_L(i_weir + 1) = Q_w^2 / max(B * y(i_weir + 1), B * 1e-6) + 0.5 * g * B * y(i_weir + 1)^2;

        pL = 0.5 * g * B * yL_rec(2:end).^2 - 0.5 * g * B * y.^2;
        pR = 0.5 * g * B * y.^2             - 0.5 * g * B * yR_rec(1:end-1).^2;
        S_bed = pL + pR;

        Rh = (B * y) ./ (B + 2 * y);
        Sf_coeff = (g * n^2 .* abs(Q)) ./ (max(A, B*1e-6) .* max(Rh, 1e-6).^(4/3));

        A_new = A - (dt / dx) * (F_mass(2:end) - F_mass(1:end-1));
        Q_rhs = Q - (dt / dx) * (F_mom_R - F_mom_L) + (dt / dx) * S_bed;
        Q_new = Q_rhs ./ (1 + dt * Sf_coeff);

        y_new = max(A_new / B, 1e-6);
        A_new = B * y_new;

        dy_max = max(abs(y_new - y));
        dq_max = max(abs(Q_new - Q));
        y = y_new; Q = Q_new; A = A_new;
        t = t + dt;

        if dy_max < tol_y && dq_max < tol_q && iter > 50
            converged = true;
            break;
        end
    end

    info.converged = converged;
    info.iter = iter;
    info.t = t;
    info.mass_err = abs(Q(end) - Q_in) / max(abs(Q_in), 1e-12);
end

function v = get_opt(s, name, default)
    if isfield(s, name), v = s.(name); else, v = default; end
end
