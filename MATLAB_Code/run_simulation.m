%% --- Furnace Simulation using an External FIS File ---

%% PHASE 1: INITIALIZATION
% -------------------------------------------------------------------------
clear; clc; close all;

% Load the Fuzzy Inference System (FIS) you created
% This file must be in the same folder as your script
furnaceFIS = readfis('furnaceController.fis');

% Simulation Parameters
T_final = 60;               % Total simulation time (seconds)
alpha = 0.03;               % Time step (seconds)
num_steps = T_final / alpha;  % Total number of steps

% Pre-allocate arrays to store history for plotting
t_history = zeros(1, num_steps + 1);
x1_history = zeros(1, num_steps + 1); % Jacket temperature
x2_history = zeros(1, num_steps + 1); % Interior temperature
u_history = zeros(1, num_steps + 1);  % Control input (heat)

% Set Initial Conditions from the exam problem
x1_history(1) = 80;  % Initial jacket temp
x2_history(1) = 85;  % Initial interior temp

%% PHASE 2: THE SIMULATION LOOP
% -------------------------------------------------------------------------
for i = 1:num_steps
    % Get the current state from our history arrays
    x1_current = x1_history(i);
    x2_current = x2_history(i);
    
    % Use the FIS to calculate the control input
    % evalfis does all the fuzzy logic work (fuzzify, infer, defuzzify)
    u_crisp = evalfis(furnaceFIS, [x1_current, x2_current]);
    u_history(i) = u_crisp; % Store the result
    
    % Use the crisp control value to find the rate of change (system dynamics)
    x1_dot = -2*x1_current + x2_current + u_crisp;
    x2_dot = x1_current - x2_current;
    
    % Update the state variables for the next time step using Euler's method
    x1_history(i+1) = x1_current + alpha * x1_dot;
    x2_history(i+1) = x2_current + alpha * x2_dot;
    t_history(i+1) = t_history(i) + alpha;
end

%% PHASE 3: PLOTTING THE RESULTS
% -------------------------------------------------------------------------
figure;

% Plot 1: Temperature vs. Time
subplot(2, 2, 1);
plot(t_history, x1_history, 'b-', 'LineWidth', 1.5);
hold on;
plot(t_history, x2_history, 'r--', 'LineWidth', 1.5);
title('Furnace Temperature Over Time');
xlabel('Time (s)');
ylabel('Temperature Excess (°C)');
legend('x1 (Jacket)', 'x2 (Interior)');
grid on;

% Plot 2: Control Input vs. Time
subplot(2, 2, 2);
plot(t_history(1:end-1), u_history(1:end-1), 'k-', 'LineWidth', 1.5);
title('Control Input (Heat) Over Time');
xlabel('Time (s)');
ylabel('Heat Input (u)');
grid on;

% Plot 3: State-Space Trajectory
subplot(2, 2, 3);
plot(x1_history, x2_history, 'g-', 'LineWidth', 1.5);
hold on;
plot(x1_history(1), x2_history(1), 'go', 'MarkerFaceColor', 'g', 'MarkerSize', 8); % Start point
title('State-Space Trajectory');
xlabel('x1 (Jacket Temp)');
ylabel('x2 (Interior Temp)');
grid on;
axis equal;

% PLOT THE 3D CONTROL SURFACE
figure; % Create a new window for this plot
gensurf(furnaceFIS);
title('Fuzzy Control Surface u(x1, x2)');
xlabel('x1 (Jacket Temp)');
ylabel('x2 (Interior Temp)');
zlabel('u (Control Input)');