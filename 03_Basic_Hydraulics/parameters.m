function p = parameters()
% PARAMETERS Default physical and numerical parameters for VAMONOS flume.
    p.g = 9.81;          % Gravitational acceleration [m/s^2]
    p.L = 15.0;          % Flume length [m]
    p.B = 0.50;          % Flume width [m]
    p.S0 = 0.0;          % Horizontal bed slope [-]
    p.alpha = 1.0;       % Kinetic energy correction factor [-]
    p.n = 0.012;         % Initial Manning roughness [s/m^(1/3)]
    p.CFL = 0.4;         % Default CFL number [-]
end
