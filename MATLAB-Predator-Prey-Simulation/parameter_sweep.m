% Parameter sweep for predator-prey simulation
% This script runs multiple simulations with different initial predator populations.

clear;
clc;
close all;

% Simulation time
tSpan = [0 50];

% Fixed initial prey population
initialPrey = 40;

% Different initial predator populations
initialPredatorValues = 2:2:20;

% Model parameters
params.alpha = 1.1;
params.beta  = 0.4;
params.delta = 0.1;
params.gamma = 0.4;

figure;
hold on;
grid on;

for k = 1:length(initialPredatorValues)
    initialPredator = initialPredatorValues(k);
    initialConditions = [initialPrey; initialPredator];

    [~, populations] = ode45(@(t, y) lotkaODE(t, y, params), tSpan, initialConditions);

    prey = populations(:, 1);
    predator = populations(:, 2);

    plot(prey, predator, 'LineWidth', 1.5);
end

xlabel('Prey Population');
ylabel('Predator Population');
title('Phase Plane for Different Initial Predator Populations');
legendLabels = "Predator Initial = " + string(initialPredatorValues);
legend(legendLabels, 'Location', 'bestoutside');

fprintf('Parameter sweep completed.\n');