clc;

% transfer functions for couplings
pairs = {
    'elevator -> pitch rate', SS_long('q', 'Elevator_cmd');
    'elevator -> normal load', SS_long('ncg_z', 'Elevator_cmd');
    'thrust -> airspeed', SS_long('Vt', 'Thrust_cmd');
    'aileron -> roll angle', SS_lat('phi', 'Aileron_cmd');
    'aileron -> roll rate', SS_lat('p', 'Aileron_cmd');
    'rudder -> yaw rate', SS_lat('r', 'Rudder_cmd');
    'rudder -> beta', SS_lat('beta', 'Rudder_cmd')
    };

for k = 1:size(pairs, 1)
    name = pairs{k, 1};
    sys = pairs{k, 2};
    tol = 1e-8 * max(abs(sys.A(:)));
    sys.A(abs(sys.A) < tol) = 0;
    sys.B(abs(sys.B) < tol) = 0;
    sys.C(abs(sys.C) < tol) = 0;
    sys.D(abs(sys.D) < tol) = 0;

    sys = minreal(sys);
    disp(name)

    poles = pole(sys);
    zeroes = zero(sys);
    disp("Poles:")
    disp(poles)
    disp("Zeroes:")
    disp(zeroes)

    figure;
    subplot(2,2,1);
    pzmap(sys);
    grid on;

    subplot(2,2,2);
    step(sys, 0:0.01:300);
    grid on;

    subplot(2,2,3:4);
    margin(sys);
    grid on;
end