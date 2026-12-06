function Sf = manning_friction(Q, y, B, n)
% MANNING_FRICTION Compute Manning friction slope Sf for rectangular channel.
%   Sf = manning_friction(Q, y, B, n)
    A = B .* y;
    Rh = (B .* y) ./ (B + 2 .* y);
    Sf = (n.^2 .* Q .* abs(Q)) ./ (A.^2 .* Rh.^(4/3));
end
