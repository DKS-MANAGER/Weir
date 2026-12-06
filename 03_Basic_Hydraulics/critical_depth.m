function yc = critical_depth(Q, B, g)
% CRITICAL_DEPTH Compute critical depth yc [m] for a rectangular channel.
    if nargin < 3
        g = 9.81;
    end
    yc = (Q.^2 ./ (g .* B.^2)).^(1/3);
end
