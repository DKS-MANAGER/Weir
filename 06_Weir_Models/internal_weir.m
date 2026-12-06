function [Q, regime, Sr] = internal_weir(Hu, Hd, B, Cd, Sr_crit, phi_fn, g)
% INTERNAL_WEIR Compute discharge Q [m^3/s] via internal weir relation.
%   [Q, regime, Sr] = internal_weir(Hu, Hd, B, Cd, Sr_crit, phi_fn, g)
%   Inputs:
%     Hu      - Upstream head above crest [m]
%     Hd      - Downstream head above crest [m]
%     B       - Crest width [m]
%     Cd      - Discharge coefficient [-]
%     Sr_crit - Submergence threshold (e.g., 0.67, calibrated per geometry)
%     phi_fn  - Function handle @(Sr) for submergence reduction factor
%     g       - Gravity [m/s^2]

    if nargin < 5 || isempty(Sr_crit), Sr_crit = 0.67; end
    if nargin < 6 || isempty(phi_fn)
        % Default Villemonte-like / smooth power-law reduction above Sr_crit
        phi_fn = @(Sr) max(0.0, (1.0 - ((Sr - Sr_crit) ./ (1.0 - Sr_crit)).^1.5).^0.385);
    end
    if nargin < 7, g = 9.81; end

    if Hu <= 0
        Q = 0.0;
        regime = 'dry';
        Sr = 0.0;
        return;
    end

    Q_free = Cd * B * sqrt(g) * (2 * Hu / 3)^(3/2);
    Sr = max(0.0, Hd / Hu);

    if Sr <= Sr_crit
        Q = Q_free;
        regime = 'free';
    else
        Q = Q_free * phi_fn(min(Sr, 0.9999));
        regime = 'submerged';
    end
end
