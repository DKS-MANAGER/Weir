function Q = yildiz_compound_model(Hu, Hd, P, B, Cd)
    g = 9.81;
    H_u = max(0, Hu - P);
    H_d = max(0, Hd - P);
    Q_free = Cd * B * sqrt(2 * g) * (H_u .^ 1.5);
    Sr = H_d ./ max(H_u, 1e-6);
    phi = max(0, min(1, 1.0 - Sr));
    Q = Q_free .* phi;
end
