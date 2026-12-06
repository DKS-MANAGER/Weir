function yn = normal_depth(Q, B, n, S0)
% NORMAL_DEPTH Solve Manning's equation iteratively for normal depth yn [m].
    if S0 <= 0
        error('normal_depth:NonPositiveSlope', 'Bed slope S0 must be > 0 for normal depth.');
    end
    if Q <= 0
        yn = 0.0;
        return;
    end
    f = @(y) (1/n) * (B*y) * ((B*y)/(B + 2*y))^(2/3) * sqrt(S0) - Q;
    % Wide-channel initial guess
    y0 = (Q * n / (B * sqrt(S0)))^(3/5);
    yn = fzero(f, [max(1e-6, 0.1*y0), max(10.0, 10*y0)]);
end
