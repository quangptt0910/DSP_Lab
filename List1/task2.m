set(0, 'defaultTextInterpreter', 'latex')
close all;clear ts; clc

FS = 12; % font size

A = 2.5;
T = 0.0285;
p = - (2*pi*(1/T)* 0.004)

ts = -0.03 ; % time start
te = 0.03 ; % time end
fs = 1/T; % frequency

f = 2000 % sampling frequency

t = ts: 1/f: te;

s = zeros(size(t))

s = A * cos(2 * pi * fs * t + p);

figure;
plot(t, s, 'mo-');
ylim([-3 3]); grid; grid minor;
xlabel('$t$ [s]'); ylabel('$s(t)$ [a.u.]');
set(gca, 'FontSize', FS, 'TickLabelInterpreter', 'latex')
xtickformat('$%g$'); ytickformat('$%g$')