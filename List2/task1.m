set(0, 'defaultTextInterpreter', 'latex')
close all;clear ts; clc

freq_sample = 2e2;
time_start = -1
time_end = 1

t = time_start: 1/freq_sample : time_end - 1/freq_sample;

% Amplitudes and Phases
A_vals = [3, 5];
phi_vals = [pi/2, pi/4];

% Define constants
w = 2*pi*2; % define f=2 for the task 

% Define the four base signals
s1 = 3 * cos(w * t + pi/2);
s2 = 3 * cos(w * t + pi/4);
s3 = 5 * cos(w * t + pi/2);
s4 = 5 * cos(w * t + pi/4);

% Store them in a cell array for easy access
S = {s1, s2, s3, s4};

signal_labels = {
    's1(t) = 3cos(wt + pi/2)',
    's2(t) = 3cos(wt + pi/4)',
    's3(t) = 5cos(wt + pi/2)',
    's4(t) = 5cos(wt + pi/4)'
};

% Define the 6 combinations we need to test (indices from S)
pairs = [1 2;  % Combo 1: s1 + s2
         1 3;  % Combo 2: s1 + s3
         1 4;  % Combo 3: s1 + s4
         2 3;  % Combo 4: s2 + s3
         2 4;  % Combo 5: s2 + s4
         3 4]; % Combo 6: s3 + s4


% hand calculation
% Format: [Amplitude_Calc, Phase_Calc_in_Radians]
%
HandCalcData = [
    5.543, 3*pi/8;   % (s1 + s2)
    8.000, pi/2;   % (s1 + s3)
    7.430, 1.075;   % (s1 + s4)
    7.430, 1.281;   % (s2 + s3)
    7.399, pi/4;   % (s2 + s4)
    9.239, 3*pi/8    % (s3 + s4)
];

for i = 1:6
    figure;
    % Get signals for this iteration
    idx1 = pairs(i, 1); % row i, col 1
    idx2 = pairs(i, 2); % row i, col 2
    sig_a = S{idx1};
    sig_b = S{idx2};

    % 1. Program-generated sum
    program_sum = sig_a + sig_b;
    
    % 2. Hand-calculated sum 
    A_hand = HandCalcData(i, 1);
    phi_hand = HandCalcData(i, 2);
    hand_calc_sum = A_hand * cos(w * t + phi_hand);
    
    % 3. Plot in the correct subplot
    hold on;
    
    % Plot individual signals (thin, gray)
    plot(t, sig_a, 'r-');
    plot(t, sig_b, 'g-');
    
    plot(t, program_sum, 'g-', 'LineWidth', 2); 
    plot(t, hand_calc_sum, 'b--', 'LineWidth', 2.5); % Hand-calc sum
    
    hold off; grid;
    grid on;
    title(sprintf('Combination: s%d(t) + s%d(t)', idx1, idx2));
    xlabel('$t$ [s]');
    ylabel('$s(t)$ [a.u]');
    
    label_1 = signal_labels{idx1}; % Get label string for first signal
    label_2 = signal_labels{idx2}; % Get label string for second signal
    label_prog = sprintf('Program Sum (s%d+s%d)', idx1, idx2);
    label_hand = 'Hand-Calc Sum (Blue Dash)';
    legend(label_1, ...
           label_2, ...
           label_prog, ...
           label_hand);
end