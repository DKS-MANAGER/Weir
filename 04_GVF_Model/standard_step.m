function [y, E, Fr] = standard_step(x, zb, Q, B, n, y_bc, direction, g, alpha)
% STANDARD_STEP Steady Gradually Varied Flow (GVF) solver using Standard Step Method.
%   [y, E, Fr] = standard_step(x, zb, Q, B, n, y_bc, direction, g, alpha)
%   Inputs:
%     x         - 1D spatial coordinates [m], monotonically increasing
%     zb        - Bed elevation [m] at each x
%     Q         - Discharge [m^3/s]
%     B         - Channel width [m]
%     n         - Manning roughness [s/m^(1/3)]
%     y_bc      - Known boundary water depth [m]
%     direction - 'upstream' (subcritical, y_bc at x(end)) or 'downstream' (supercritical, y_bc at x(1))
%     g, alpha  - Gravity (9.81) and kinetic energy factor (1.0)
%   Outputs:
%     y, E, Fr  - Water depth [m], specific energy [m], Froude number [-]

    if nargin < 8, g = 9.81; end
    if nargin < 9, alpha = 1.0; end

    N = numel(x);
    y = zeros(size(x));
    E = zeros(size(x));
    Fr = zeros(size(x));
    yc = critical_depth(Q, B, g);

    if strcmpi(direction, 'upstream')
        idx_order = N:-1:2;
        y(N) = y_bc;
    elseif strcmpi(direction, 'downstream')
        idx_order = 1:(N-1);
        y(1) = y_bc;
    else
        error('standard_step:InvalidDirection', 'direction must be ''upstream'' or ''downstream''.');
    end

    for k = idx_order
        if strcmpi(direction, 'upstream')
            i_known = k;
            i_unk = k - 1;
            dx = x(i_known) - x(i_unk); % positive
            sgn = 1; % H_unk = H_known + hL
        else
            i_known = k;
            i_unk = k + 1;
            dx = x(i_unk) - x(i_known); % positive
            sgn = -1; % H_unk = H_known - hL
        end

        yk = y(i_known);
        [Ek, ~] = specific_energy(Q, yk, B, g, alpha);
        Sfk = manning_friction(Q, yk, B, n);
        Hk = zb(i_known) + Ek;

        res = @(yu) (zb(i_unk) + specific_energy(Q, yu, B, g, alpha)) - ...
                    (Hk + sgn * 0.5 * (Sfk + manning_friction(Q, yu, B, n)) * dx);

        if strcmpi(direction, 'upstream')
            lo = yc * 1.001;
            hi = max(yk * 5.0, yc * 20.0);
        else
            lo = max(1e-5, yk * 0.1);
            hi = yc * 0.999;
        end

        if res(lo) * res(hi) > 0
            error('standard_step:CriticalSingularity', ...
                'No valid %s root at x=%.3f m (flow approaches critical depth yc=%.4f m).', ...
                direction, x(i_unk), yc);
        end
        y(i_unk) = fzero(res, [lo, hi]);
    end

    for i = 1:N
        [E(i), Fr(i)] = specific_energy(Q, y(i), B, g, alpha);
    end
end
