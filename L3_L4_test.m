mdl = 'linear_decoupled_system';
params;                % gains
initial_L2(1,1) = 100; %ft

simOut = sim(mdl, 'StopTime','60', ...
    'SolverType','Fixed-step', 'Solver','ode4', 'FixedStep','0.001');

hTS = simOut.logsout.get('h').Values;
nzTS= simOut.logsout.get('nz').Values;
h = hTS.Data;
nz = nzTS.Data;
t = hTS.Time;


t0 = 30;  t1 = 60;                                 % command on / off
on = t >= t0 & t <= t1;

L3_pass = all(abs(h(on)) <= 30);
L4_pass = all(abs(nz) <= 0.5);

% Printing and Plotting
fprintf('The altitude from 100ft above trim goes back to +- 30 within 30s %d \n',L3_pass)
fprintf('The normal load does not exceed 0.5g %d \n',L4_pass)

figure;
plot(t,h)
figure;
plot(t,nz)


