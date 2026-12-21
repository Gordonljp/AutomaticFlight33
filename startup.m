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

p = 2;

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
    
<<<<<<< HEAD
    sisotool(sys)
=======
    
>>>>>>> origin/longitudinal
    
end