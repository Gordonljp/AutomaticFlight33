clc;

if ~exist('SS_long', 'var')
    setup_f16;
    FindF16Dynamics
end

pairs = {
    'elevator -> pitch rate', SS_long('q', 'Elevator_cmd');
    'elevator -> normal load', SS_long('ncg_z', 'Elevator_cmd');
    'thrust -> airspeed', SS_long('Vt', 'Thrust_cmd');
    };

p = false;

if p ~= 'false'
    name = pairs{p, 1};
    sys = pairs{p, 2};
    tol = 1e-8 * max(abs(sys.A(:)));
    sys.A(abs(sys.A) < tol) = 0;
    sys.B(abs(sys.B) < tol) = 0;
    sys.C(abs(sys.C) < tol) = 0;
    sys.D(abs(sys.D) < tol) = 0;
    
    sys = minreal(sys);
    disp(name);
    
end

%% initialization
index_thrust_state = 6;
index_elevator_state = 7;
nx = size(A_long,1);
C_act = zeros(2,nx);
C_act(1,6) = 1;
C_act(2,7) = 1;
C_aug =[C_long; C_act];
D_aug = [D_long; zeros(2, size(B_long, 2))];
initial_L2 = zeros(nx,1);
initial_L2(1,1) = 0; %ft
initial_L2(3,1) = 0; %ft/s
