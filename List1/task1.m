set(0, 'defaultTextInterpreter', 'latex')
close all;clear ts; clc

FS = 12; % font size

A = 3.5;
T = 0.017;
p = pi;

ts = -0.04 ; % time start
te = 0.04 ; % time end
fs = 1/T; % frequency

f = 2000 % sampling frequency

t = ts: 1/f: te;

s = zeros(size(t))

s = A * cos(2 * pi * fs * t + p);

figure;
plot(t, s, 'mo-'); grid; grid minor;
xlabel('$t$ [s]'); ylabel('$s(t)$ [a.u.]');
set(gca, 'FontSize', FS, 'TickLabelInterpreter', 'latex')
xtickformat('$%g$'); ytickformat('$%g$')