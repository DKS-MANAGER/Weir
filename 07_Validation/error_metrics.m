function m = error_metrics(y_sim, y_exp, Q_sim, Q_exp)
% ERROR_METRICS Compute standard validation metrics (MAE, RMSE, NRMSE, EQ).
    err = y_sim(:) - y_exp(:);
    m.MAE = mean(abs(err));
    m.RMSE = sqrt(mean(err.^2));
    rng_exp = max(y_exp(:)) - min(y_exp(:));
    if rng_exp > 0
        m.NRMSE = m.RMSE / rng_exp;
    else
        m.NRMSE = NaN;
    end
    m.MaxErr = max(abs(err));
    if nargin >= 4 && ~isempty(Q_sim) && ~isempty(Q_exp)
        m.EQ_pct = abs(Q_sim - Q_exp) / abs(Q_exp) * 100;
    else
        m.EQ_pct = NaN;
    end
end
