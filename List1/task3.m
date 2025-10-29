close all;clear ts; clc

n = 5; % number of signals

% You can generate n random numbers in the interval (a,b) with the formula
% r = a + (b-a).*rand(1,n) (1xn). or (n, 1) (nx1) 
f = 1 + (15 - 1).*rand(1, n); % array of n samples frequencies between 1 - 15 Hz

A = randi(20, 1, n); % array of n amplitude samples between 1 - 20

p = 2 * pi *rand(1, n) % phase between -2pi - 2pi

fs = 200; % sampling frequency

t = -0.5+1/fs:1/fs:0.5-1/fs; % time vector from 0 to 1 second with sampling frequency fs
s = zeros(n, length(t)) % Preallocate

for ii = 1 : n
    s(ii, :) = A(ii) * cos(2 * pi * f(ii) * t + p(ii))
end

% Plot each signal in subplots
for ii = 1 : n
    figure;
    plot(t, s(ii, :), 'b-'); grid; grid minor;
    
    xlabel('Time (s)');
    ylabel('Amplitude');
    title(sprintf('Signal %d:', ii));

end

% Display results
disp('Original vs Identified Parameters:');
disp(table((1:n)', f', A', p',  ...
    'VariableNames', {'Signal', 'Original_f', 'Original_A', 'Original_p', }));