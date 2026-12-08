function [Q, regime, r] = internal_weir(zU, zD, zb, zw, B, Cd)
% INTERNAL_WEIR Published two-branch internal weir relation (Garcia-Alen et al., 2021).
%   [Q, regime, r] = internal_weir(zU, zD, zb, zw, B, Cd)
%   Inputs:
%     zU - Upstream water-surface elevation [m]
%     zD - Downstream water-surface elevation [m]
%     zb - Channel bed elevation [m]
%     zw - Weir crest elevation [m]
%     B  - Channel/weir width [m]
%     Cd - Geometry-specific discharge coefficient (e.g., 1.99 for Weir 3, 2.13 for Weir 4)
%   Outputs:
%     Q      - Discharge [m^3/s]
%     regime - 'dry', 'free', or 'submerged'
%     r      - Bed-referenced submergence ratio (zD - zb) / (zU - zb)

    if zU <= zw
        Q = 0.0;
        regime = 'dry';
        r = 0.0;
        return;
    end

    r = max(0.0, (zD - zb) / max(zU - zb, 1e-9));

    Q_free = Cd * B * (zU - zw)^(3/2);
    Q_sub  = 2.6 * Cd * B * max(0.0, zD - zw) * (zU - zw)^(1/2);

    % Smooth transition around r = 0.67 to prevent limit-cycle oscillation
    w = 0.5 * (1.0 + tanh((r - 0.67) / 0.02));
    Q = (1.0 - w) * Q_free + w * Q_sub;

    if r < 0.67
        regime = 'free';
    else
        regime = 'submerged';
    end
end
