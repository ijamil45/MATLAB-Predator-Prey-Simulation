% MATLAB Predator-Prey Simulation
% Main script for simulating a Lotka-Volterra predator-prey model.

clear;
clc;
close all;

% Simulation time
tStart = 0;
tEnd = 50;
tSpan = [tStart tEnd];

% Initial populations
initialPrey = 40;
initialPredator = 9;
initialConditions = [initialPrey; initialPredator];

% Model parameters
params.alpha = 1.1;   % Prey growth rate
params.beta  = 0.4;   % Predation rate
params.delta = 0.1;   % Predator reproduction rate
params.gamma = 0.4;   % Predator death rate

% Solve system using ode45
[t, populations] = ode45(@(t, y) lotkaODE(t, y, params), tSpan, initialConditions);

prey = populations(:, 1);
predator = populations(:, 2);

% Plot population over time
figure;
plot(t, prey, 'LineWidth', 2);
hold on;
plot(t, predator, 'LineWidth', 2);
grid on;
xlabel('Time');
ylabel('Population');
title('Predator-Prey Populations Over Time');
legend('Prey', 'Predator');

% Plot phase plane
figure;
plot(prey, predator, 'LineWidth', 2);
grid on;
xlabel('Prey Population');
ylabel('Predator Population');
title('Predator-Prey Phase Plane');

% Display summary
fprintf('Simulation completed.\n');
fprintf('Maximum prey population: %.2f\n', max(prey));
fprintf('Maximum predator population: %.2f\n', max(predator));
fprintf('Minimum prey population: %.2f\n', min(prey));
fprintf('Minimum predator population: %.2f\n', min(predator));