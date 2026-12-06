function zb = weir_topography(x, P, Lc, x_crest_start, slope_up, slope_down)
% WEIR_TOPOGRAPHY Build trapezoidal broad-crested weir bed profile zb(x).
%   zb = weir_topography(x, P, Lc, x_crest_start, slope_up, slope_down)
%   Inputs:
%     x             - Spatial grid [m]
%     P             - Weir crest height [m]
%     Lc            - Crest length [m]
%     x_crest_start - Start x-coordinate of flat crest [m]
%     slope_up      - Upstream ramp length (0 for vertical step) [m]
%     slope_down    - Downstream ramp length (0 for vertical drop) [m]

    if nargin < 5, slope_up = 0.0; end
    if nargin < 6, slope_down = 0.0; end

    zb = zeros(size(x));
    x_cs = x_crest_start;
    x_ce = x_crest_start + Lc;

    % Crest
    zb(x >= x_cs & x <= x_ce) = P;

    % Upstream ramp
    if slope_up > 0
        idx_u = (x >= (x_cs - slope_up)) & (x < x_cs);
        zb(idx_u) = P * (x(idx_u) - (x_cs - slope_up)) / slope_up;
    end

    % Downstream ramp
    if slope_down > 0
        idx_d = (x > x_ce) & (x <= (x_ce + slope_down));
        zb(idx_d) = P * (1.0 - (x(idx_d) - x_ce) / slope_down);
    end
end
