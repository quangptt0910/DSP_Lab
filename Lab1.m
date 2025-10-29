set(0, 'defaultTextInterpreter', 'latex')


close all;clear ts; clc

FS = 20;

fs = 1e2; % sampling frequency = 100 [Hz]
ts = 0; % starting point [s]
te = 1; % ending point [s]

t = ts : 1/fs : te - 1/fs; % Discrete time domain [s] ts-> te-1/fs

if mod(length(t), 2) % If the number of samples is odd ..
    t(end) = []; % .. then remove the last sample point 
end

s = zeros(size(t)); % Preallocate memory for s 
A = [2 3 5]; % Amplitudes [V]
f = [1 7 15]; % Frequencies [Hz]
p = [pi/4 pi/2 0] % Phase shifts [rad]
for ii = 1 : length(A)
    s = s + A(ii) * cos(2 * pi * f(ii) * t + p(ii));
end

subplot(3, 1, 1);
plot(t, s, 'mo-'); grid; grid minor;
xlabel('$t$ [s]'); ylabel('$s(t)$ [a.u.]');
set(gca, 'FontSize', FS, 'TickLabelInterpreter', 'latex')
xtickformat('$%g$'); ytickformat('$%g$')


%figure; % Frequency-domain representation [Hz]
L = length(s); % Length of s in samples
S = fft(s); % The fourier transform of s(t)

P2 = abs(S / L);
P1 = P2(1 : L / 2 + 1); % P2 is a Two-sided amplitude spectrum
P1(2 : end - 1) = 2 * P1(2 : end - 1); % multiplied by 2 for reflect
                                       % the enfery if negative frequencies
                                       % One-sided amplitude spectrum (>0)
ff = fs * (0 : (L / 2)) / L; % Discrete frequency domain [Hz]

%stem(ff, P1, 'm'); grid; grid minor
%xlabel('$f$ [Hz]'); ylabel('$|P(f)|$');
%set(gca, 'FontSize', FS, 'TickLabelInterpreter', 'latex')
%xtickformat('$%g$'); ytickformat('$%g$')

subplot(3, 1, 2);
S_shifted = fftshift(S); % fftshift: Shift zero frequency component to center of spectrum
P2_shifted = abs(S_shifted / L); % Compute the shifted amplitude spectrum
f_shifted =  (-(L/2) : (L/2 - 1)) * (fs / L); % Discrete frequency domain for new

stem(f_shifted,P2_shifted,'m'); grid; grid minor
xlabel('$f$ [Hz]'); ylabel('$P(f)$');
set(gca, 'FontSize', FS, 'TickLabelInterpreter', 'latex')
xtickformat('$%g$'); ytickformat('$%g$')


% phase shift
subplot(3, 1, 3);
phase = angle(S_shifted);
threshold = 1e-12; % threshold
phase(abs(S_shifted) < threshold) = 0; % Apply threshold for phase shifted

stem(f_shifted, phase,'bo-'); grid; grid minor;
xlabel('$f$ [Hz]'); ylabel('$Phase$ [rad]');
set(gca, 'FontSize', FS, 'TickLabelInterpreter', 'latex');
xtickformat('$%g$'); ytickformat('$%g$');