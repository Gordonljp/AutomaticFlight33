mdl = 'linear_decoupled_system';
params;                                         % gains
initial_L2(3,1) = -20; %ft/s
simOut = sim(mdl, 'StopTime','60', ...
    'SolverType','Fixed-step', 'Solver','ode4', 'FixedStep','0.001');

vtTS = simOut.logsout.get('Vt').Values;
th_actTS= simOut.logsout.get('thrust_act').Values; %actual elevator deflection
thTS = simOut.logsout.get('thrust').Values;
th = thTS.Data;
th_act = th_actTS.Data;
t = vtTS.Time;
vt = vtTS.Data;

t0 = 30;  t1 = 60;                                 % command on / off
on = t >= t0 & t <= t1;

band = 0.4;                                   %settling time band for 2% of 20 ft/s
iOut = find(abs(vt) > band, 1, 'last');
tSettle = t(min(iOut+1, numel(t)));
% thrust limits
th_trim = trim.thrust;   %Real thrust
th_tot  = th_trim + th_act;% total Thrust
th_rate = diff(th_act) ./ diff(t); %actual thrust rate

L2_pass = all(abs(vt(t >= 30)) <= 12);
vt_overshoot = 0-max(vt); % abs removed to show undershoot

% Printing and Plotting
fprintf('Speed reaches and stays between +-12ft/s of trim value (L2 Test Pass) %d \n',L2_pass)
fprintf('Speed overshoot: %.2f ft/s\n', vt_overshoot)
fprintf('Settling time: %.2f s \n',tSettle)
fprintf('Total Thrust: %.2f lbf \n',max(th_tot))
fprintf('Thrust rate: %.2f lbf/s\n',max(th_rate))
figure;

plot(t,vt+600)
yline(600,'--')
figure;
plot(t,th,'--',t,th_act)


