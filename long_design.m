%% Setup
clc
run setup_f16.m 
run FindF16Dynamics.m 
run long_params.m
%% Plant channels

El_q = SS_long('q', 'Elevator_cmd');
El_nz = SS_long('ncg_z', 'Elevator_cmd');

%% inner loop
figure; rlocus(-El_q); grid on
sgrid([0.5 0.7], [])          
axis([-25 2 -15 15])          
title('Root locus, elevator -> q (-El_q for negative feedback)')

% K_q between 13-20 from root locus to have high damping on the short
% period

t = 0:0.001:20;

gains = [-7 -8 -9 -10 -11 -12];
figure; hold on
step(El_q, t)
for k = gains
    CL = feedback(SS_long, k, iEl, oq);
    step(CL('q','Elevator_cmd'), t)
    noise_est = abs(k) * sqrt(var_q)*sqrt(20.2*Ts_noise/2)
end
hold off; grid on; xlim([0 5])
legend(['Open loop', compose('K_q = %g', gains)])

K_q = -11;
CL_q = feedback(SS_long, K_q, iEl, oq);
damp(CL_q)
noise_est = abs(K_q) * sqrt(var_q)*sqrt(20.2*Ts_noise/2)
%% outer loop
G_nz = CL_q('ncg_z','Elevator_cmd');
G0 = dcgain(G_nz)
zero(G_nz)
figure; step(G_nz, 0:0.01:500); grid on
G0_short = -0.57  %on a short timescale -0.57 is a good approx, later the phugoid dominates and the response becomes mixed
