mdl = 'linear_decoupled_system';
params;                                         % gains
simOut = sim(mdl, 'StopTime','10', ...
    'SolverType','Fixed-step', 'Solver','ode4', 'FixedStep','0.001');


nzTS = simOut.logsout.get('nz').Values; 
t = nzTS.Time;  
nz = nzTS.Data;
elTS= simOut.logsout.get('elevator_act').Values; %actual elevator deflection
t0 = 1;  t1 = 6;                                 % command on / off
on = t >= t0 & t <= t1;
%rise time crossing 0.02 and 0.18
i10  = find(t >= t0 & nz >= 0.02, 1);
i90  = find(t >= t0 & nz >= 0.18, 1);
rise = t(i90) - t(i10);
peak = max(nz(on));                              % must be <= 0.22
win  = t >= t0+4 & t <= t1;                      % 4-5 s after command
bandOK = all(nz(win) >= 0.19 & nz(win) <= 0.21);
maxErr = max(abs(nz(win) - 0.2));
% elevator limits
e_trim = trim.control(1);   %elevator deflection at trim
el_tot  = e_trim + elTS.Data;% total deflection
el_rate = diff(elTS.Data) ./ diff(elTS.Time); %actual elevator rate
%printing and plotting
fprintf('Rise time  %.3f s  (<= 1)\n', rise);
fprintf('Peak       %.4f    (<= 0.22)\n', peak);
fprintf('Max error 4-5 s: %.4f  (<= 0.01)  band OK: %d\n', maxErr, bandOK);
fprintf('Elevator   max |total| %.2f deg (<= 25), max |rate| %.1f deg/s (<= 60)\n', ...
    max(abs(el_tot)), max(abs(el_rate)));

ref = 0.2*(t >= t0 & t < t1);
figure; plot(t, ref, '--', t, nz); grid on
xlabel('t [s]'); ylabel('n_z increment [-]'); legend('n_{z,cmd}','n_z')
title('Load factor step pulse respone (L1)')