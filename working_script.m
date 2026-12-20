SS_long.InputName
SS_long.OutputName
CL_q =feedback(SS_long, K_q, 2, 5);
G_nz = CL_q('ncg_z','Elevator_cmd'); 
L = pid(K_n, Ki_n)*G_nz;
T= feedback(L, 1);
damp(T)
figure('Name','Margins for load factor loop with PID controller, open loop');
margin(L)
figure('Name','Margins for load factor loop with PID controller, closed loop');
margin(T)

%% for L2 thrust to airspeed

CL_q   = feedback(SS_long, K_q, 2, 5); 
CL_qnz = feedback(CL_q, pid(K_n, Ki_n), 2, 6);
G_V = CL_qnz('Vt', 'Thrust_cmd');

sisotool(G_V)
damp(G_V); 
zero(G_V)


