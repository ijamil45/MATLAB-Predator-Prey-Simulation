function dydt = lotkaODE(~, y, params)
% lotkaODE Defines the Lotka-Volterra predator-prey equations.
%
% Inputs:
%   y(1) = prey population
%   y(2) = predator population
%   params = structure containing alpha, beta, delta, gamma
%
% Output:
%   dydt = derivatives of prey and predator populations

prey = y(1);
predator = y(2);

alpha = params.alpha;
beta  = params.beta;
delta = params.delta;
gamma = params.gamma;

dPreydt = alpha * prey - beta * prey * predator;
dPredatordt = delta * prey * predator - gamma * predator;

dydt = [dPreydt; dPredatordt];

end