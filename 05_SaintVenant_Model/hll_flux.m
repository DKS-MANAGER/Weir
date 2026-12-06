function F = hll_flux(yL, qL, yR, qR, B, g)
% HLL_FLUX Compute HLL numerical flux for 1D Saint-Venant equations.
%   F = hll_flux(yL, qL, yR, qR, B, g)
%   Inputs:
%     yL, qL - Left state depth [m] and discharge [m^3/s] (can be vectors)
%     yR, qR - Right state depth [m] and discharge [m^3/s]
%     B, g   - Channel width [m] and gravity [m/s^2]
%   Output:
%     F      - 2xN matrix [F_mass; F_momentum]

    dry_tol = 1e-6;
    AL = B .* yL;
    AR = B .* yR;

    VL = zeros(size(yL));
    VR = zeros(size(yR));
    maskL = yL > dry_tol;
    maskR = yR > dry_tol;
    VL(maskL) = qL(maskL) ./ AL(maskL);
    VR(maskR) = qR(maskR) ./ AR(maskR);

    cL = sqrt(g .* max(yL, 0));
    cR = sqrt(g .* max(yR, 0));

    sL = min(VL - cL, VR - cR);
    sR = max(VL + cL, VR + cR);

    FL1 = qL;
    FL2 = qL .* VL + 0.5 .* g .* B .* yL.^2;

    FR1 = qR;
    FR2 = qR .* VR + 0.5 .* g .* B .* yR.^2;

    F1 = zeros(size(yL));
    F2 = zeros(size(yL));

    % Supersonic left (sL >= 0)
    idxL = sL >= 0;
    F1(idxL) = FL1(idxL);
    F2(idxL) = FL2(idxL);

    % Supersonic right (sR <= 0)
    idxR = sR <= 0;
    F1(idxR) = FR1(idxR);
    F2(idxR) = FR2(idxR);

    % Subcritical / transcritical (sL < 0 < sR)
    idxM = ~(idxL | idxR);
    denom = sR(idxM) - sL(idxM);
    F1(idxM) = (sR(idxM).*FL1(idxM) - sL(idxM).*FR1(idxM) + ...
                sL(idxM).*sR(idxM).*(AR(idxM) - AL(idxM))) ./ denom;
    F2(idxM) = (sR(idxM).*FL2(idxM) - sL(idxM).*FR2(idxM) + ...
                sL(idxM).*sR(idxM).*(qR(idxM) - qL(idxM))) ./ denom;

    F = [F1; F2];
end
