%%Trim
de_trim = trim.control(1);
T_trim = trim.thrust;
V0 = trim.state(7);
%%Actuator Limits (from 2.4)
de_max = 25;
de_rate_max = 60;
T_min = 1000;
T_max = 19000;
T_rate_max = 10000;
%% Signal indices
oq = 5;
onz = 6;
oV = 3;
iEl = 2;
iTh = 1;
iV_state = 3;
iEl_state = 7;
ITh_state = 6;
%%Noise (from 2.3)
noise_on = 0;
Ts_noise = 0.01;
var_q = 9e-05;
var_nz = 1e-03;
seeq_q = 1;
%%Gains (placeholders for now)
K_q = -11;
Kp_nz = -1;
Ki_nz = -1;
tau_q = 0.01;
tau_nz = 0.01;
use_filt_q = 0;
use_filt_nz = 0;
KP_V = 1;
Ki_V = 1;

%%Initial cons
x0_long = zeros(size(A_long,1),1);
int_nz0 = 0;
filt_q0 = 0;
filt_nz0 = 0;
z0_L2 = 0;
int_V0 = 0;

%%Test settings
nz_step = 0.2;
t_on = 0;
t_off = 5;
t_end_L1 = 10;
t_end_L2 = 60;
dt_sim = 0.01;
dt_log = 0.01;
