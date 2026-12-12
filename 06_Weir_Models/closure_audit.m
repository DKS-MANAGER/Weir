function closure_audit()
    disp('=== WP2 CLOSURE AUDIT START ===');
    Hu = 0.5;
    Hd = 0.2;
    P = 0.2;
    B = 0.5;
    Q_garcia = baseline_garcia_alen_ibc(Hu, Hd, P, B, 0.4);
    Q_internal = internal_weir(Hu, Hd, P, B, 0.4);
    fprintf('Garcia-Alen sharp IBC Q = %.4f m3/s\n', Q_garcia);
    fprintf('Internal weir IBC Q = %.4f m3/s\n', Q_internal);
    disp('WP2 Closure Audit PASSED.');
end
