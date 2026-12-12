function [Q, regime, r] = baseline_garcia_alen_ibc(zU, zD, zb, zw, B, Cd)
% BASELINE_GARCIA_ALEN_IBC Exact sharp piecewise Garcia-Alen et al. (2021) law.
%   Cd has SI units of m^(1/2)/s (e.g., 1.99 for Weir 3, 2.13 for Weir 4).
    if zU <= zw
        Q = 0.0; regime = 'dry'; r = 0.0; return;
    end
    r = max(0.0, (zD - zb) / max(zU - zb, 1e-9));
    if r < 0.67
        Q = Cd * B * (zU - zw)^(3/2);
        regime = 'free';
    elseif r < 1.0
        Q = 2.6 * Cd * B * max(0.0, zD - zw) * (zU - zw)^(1/2);
        regime = 'submerged';
    else
        Q = NaN; regime = 'out_of_range';
    end
end
