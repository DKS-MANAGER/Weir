function [E, Fr] = specific_energy(Q, y, B, g, alpha)
% SPECIFIC_ENERGY Compute specific energy E [m] and Froude number Fr [-].
    if nargin < 4, g = 9.81; end
    if nargin < 5, alpha = 1.0; end
    A = B .* y;
    V = Q ./ A;
    E = y + alpha .* (V.^2) ./ (2 .* g);
    Fr = V ./ sqrt(g .* y);
end
