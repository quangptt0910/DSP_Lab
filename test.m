A = 3.5; % Amplitude in arbitrary units
f = 1 / 0.016; % Frequency in Hz
p = -pi; % Phase in radians
t = -0.04:0.0001:0.04; % Time vector from -0.04 to 0.04 seconds with a small increment

s = A * cos(2 * pi * f * t + p); % Calculate s(t)

figure; % Create a new figure
plot(t, s); % Plot s(t) against time
xlabel('Time (s)'); % Label x-axis
ylabel('s(t)'); % Label y-axis
title('Plot of s(t) = A*cos(2\pi*f*t + p)'); % Title of the plot
ylim([-4 4]); % Set y-axis limits from -4 to 4
grid on; % Enable grid