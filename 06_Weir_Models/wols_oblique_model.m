function [Vn, Vt, Lc] = wols_oblique_decompose(Q, B, hu, theta_deg)
% WOLS_OBLIQUE_DECOMPOSE Crest-normal and crest-parallel approach velocity.
    theta = deg2rad(theta_deg);
    V = Q / max(B * hu, 1e-9);
    Vn = V * cos(theta);  % Normal (perpendicular) to crest - goes over the weir
    Vt = V * sin(theta);  % Parallel to crest - slides along the weir
    Lc = B / max(cos(theta), 1e-6);  % Actual crest length (longer than B)
end
