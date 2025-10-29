set(0, 'defaultTextInterpreter', 'latex');
close all; clear all; clc;

FS = 18; % Font size
fs = 1e2 ; % sampling frequency {Hz}
ts = 0; % Starting point {s}
te = 2; % Ending point {s}
t = ts : 1/fs : te - 1/fs; % Discrete time domain {s}

% make sure signal has even number of points
if mod(length(t), 2)
    t(end) = []; 
end

% Define parameters
f = 1; % Frequency [Hz] (constant for all)
w = 2 * pi * f; % Angular frequency [rad/s]
% Define the four base signals
A = [3, 3, 5, 5];
p = [pi/2, pi/4, pi/2, pi/4];
s1 = A(1) * cos(w * t + p(1));
s2 = A(2) * cos(w * t + p(2));
s3 = A(3) * cos(w * t + p(3));
s4 = A(4) * cos(w * t + p(4));
% Store signals and parameters in cell arrays for easier looping
signals = {s1, s2, s3, s4};
A_vals = {A(1), A(2), A(3), A(4)};
p_vals = {p(1), p(2), p(3), p(4)};
% --- NEW: Define LaTeX strings for the phases for cleaner legends ---
p_strings = {'\pi/2', '\pi/4', '\pi/2', '\pi/4'};
% Define the 6 combinations to plot
% Each row is [index_of_sig1, index_of_sig2]
combinations = [1, 2;
1, 3;
1, 4;
2, 3;
2, 4;
3, 4];
% --- REMOVED: Figure creation moved inside loop ---
for k = 1 : size(combinations, 1)
    
    % --- NEW: Create a new figure for the 1st and 4th plot ---
    if k == 1
        figure('Position', get(0, 'ScreenSize')) % First figure
    elseif k == 4
        figure('Position', get(0, 'ScreenSize')) % Second figure
    end
    
    % Get the indices for the two signals to sum
    idx1 = combinations(k, 1);
    idx2 = combinations(k, 2);
    
    
    % Get the signals, parameters, and names
    sig1 = signals{idx1};
    sig2 = signals{idx2};
    
    A1 = A_vals{idx1};
    p1 = p_vals{idx1};
    A2 = A_vals{idx2};
    p2 = p_vals{idx2};
    
    % --- NEW: Get the phase strings ---
    p_str1 = p_strings{idx1};
    p_str2 = p_strings{idx2};
    
    % Calculate the sum signal (Numerical Sum)
    s_sum = sig1 + sig2;
    
    % Calculate the parameters for the analytical sum
    % X = A1*cos(p1) + A2*cos(p2)
    % Y = A1*sin(p1) + A2*sin(p2)
    % A' = sqrt(X^2 + Y^2)
    % phi' = atan2(Y, X)
    
    X = A1 * cos(p1) + A2 * cos(p2);
    Y = A1 * sin(p1) + A2 * sin(p2);
    
    A_prime = sqrt(X^2 + Y^2);
    p_prime = atan2(Y, X);
    
    % --- NEW: Calculate the analytical sum signal ---
    s_analytical = A_prime * cos(w * t + p_prime);
    
    % --- NEW: Create the dynamic legend strings ---
    leg_s1 = sprintf('$s_%d(t) = %g \\cos(\\omega t + %s)$', idx1, A1, p_str1);
    leg_s2 = sprintf('$s_%d(t) = %g \\cos(\\omega t + %s)$', idx2, A2, p_str2);
    leg_sum_numerical = sprintf('$s_%d(t) + s_%d(t)$', idx1, idx2);
    leg_sum_analytical = sprintf('$s_%d(t) + s_%d(t) = %.2f \\cos(\\omega t + %.2f)$', ...
                                 idx1, idx2, A_prime, p_prime);
    
    
    % --- NEW: Calculate subplot index ---
    if k <= 3
        plot_idx = k;
    else
        plot_idx = k - 3;
    end
    
    % --- UPDATED: Use 3x1 layout for subplots ---
    subplot(3, 1, plot_idx);
    hold on;
    % Plot the 4 signals
    plot(t, sig1, 'r:'); % Component 1
    plot(t, sig2, 'b:'); % Component 2
    plot(t, s_sum, 'k-', 'LineWidth', 2); % Numerical Sum
    plot(t, s_analytical, 'c--', 'LineWidth', 1.5); % Analytical Sum
    grid on; grid minor;
    
    % Add labels and legend
    
    xlabel('$t$ [s]');
    ylabel('$s(t)$ [V]');
    
    % --- UPDATED: Use new legend strings AND add 'Interpreter' ---
    legend(leg_s1, leg_s2, leg_sum_numerical, leg_sum_analytical, ...
           'Location', 'northwest', 'Interpreter', 'latex');
           
    set(gca, 'FontSize', FS, 'TickLabelInterpreter', 'latex');
    ytickformat('$%g$'); xtickformat('$%g$');
    xlim([t(1), t(end)]);
    hold off;
end