<<<<<<< HEAD
K_q = 0.5;
K_n = -3.7;
Ki_n = -1.7;
Kd_n = 0;
=======
K_q = -11;
K_n = -4.7; %-3.7
Ki_n = -2.7; %-1.7
Kd_n = 0; %0
index_thrust_state = 6;
index_elevator_state = 7;
nx = size(A_long,1);
C_act = zeros(2,nx);
C_act(1,6) = 1;
C_act(2,7) = 1;
C_aug =[C_long; C_act];
D_aug = [D_long; zeros(2, size(B_long, 2))];
initial_L2 = zeros(nx,1);
initial_L2(3,1) = -20;
K_v = 190;
Ki_v = 12;
Kd_v = 0;
>>>>>>> origin/longitudinal
