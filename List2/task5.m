set(0, 'defaultTextInterpreter', 'latex')

close all;clear ts; clc

FS = 14;

fs = 1e3; % sampling frequency
ts = 0; % starting point [s]
te = 2; % ending point [s]

t = ts : 1/fs : te - 1/fs; % Discrete time domain [s] ts-> te-1/fs

if mod(length(t), 2) % If the number of samples is odd ..
    t(end) = []; % .. then remove the last sample point 
end

s = zeros(5, length(t))

s(1, :) = 2 + cos(110*pi*t + pi/3) + 3*cos(140*pi*t+pi/5)
s(2, :) = 2.5 + 3.5*cos(14*pi*t + pi/4) + 4*cos(60*pi*t - pi/3) + 3*cos(90*pi*t + pi/2)
s(3, :) = 15*cos(310*pi*t + pi/4) + 14*cos(410*pi*t - pi/2)
s(4, :) = 7 + cos(650*pi*t + pi/2) + 13*cos(540*pi*t - pi/3) + 10*sin(250*pi*t + pi/7)
s(5, :) = 23 + 20*cos(19*pi*t + pi/3) + 15*cos(45*pi*t - pi/6 + pi);


for ii = 1 : 5
    figure;

    subplot(3, 1, 1);
    plot(t, s(ii, :), 'b-'); grid; grid minor;

    xlabel('$t$ [s]')
    ylabel('$s(t)$')
    S = fft(s(ii, :))

    % Amplitude specturm
    L = length(s(ii, :)) % len of Sii in sample
    S_shift = fftshift(S)
    threshold_1 = 0.02;
    S_shift(abs(S_shift) < threshold_1) = 0;
    P2 = abs(S_shift / L);
    ff = ((-L/2) : (L/2 - 1)) * (fs / L);
    
    subplot(3, 1, 2)
    stem(ff, P2, 'm'); grid; grid minor;
    xlabel('$f$ [Hz]'); ylabel('$|P(f)|$');
    set(gca, 'FontSize', FS, 'TickLabelInterpreter', 'latex')
    xtickformat('$%g$'); ytickformat('$%g$')


    % Phase spectrum
    subplot(3, 1, 3)
    phase = angle(S_shift);
    threshold = 1e-12;
    phase(abs(S_shift) < threshold) = 0;

    stem(ff, phase,'bo-'); grid; grid minor;
    xlabel('$f$ [Hz]'); ylabel('$Phase$ [rad]');
    set(gca, 'FontSize', FS, 'TickLabelInterpreter', 'latex');
    xtickformat('$%g$'); ytickformat('$%g$');

end


%rules Nyqust - Shanon sampling theorem: fs should at least x2 times than
%biggest frequency