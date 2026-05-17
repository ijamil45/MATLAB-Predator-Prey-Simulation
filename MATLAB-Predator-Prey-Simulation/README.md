# MATLAB Predator-Prey Simulation

This MATLAB project simulates a predator-prey system using the Lotka-Volterra model and MATLAB's `ode45` solver.

The project is based on MathWorks' official Predator-Prey / ordinary differential equations examples.

## Features

- Simulates prey and predator populations over time
- Uses MATLAB's `ode45` ODE solver
- Generates population-vs-time plots
- Generates phase-plane plots
- Includes a parameter sweep script for multiple initial predator populations

## Files

- `run_predator_prey.m` — main simulation script
- `lotkaODE.m` — ODE function for the Lotka-Volterra system
- `parameter_sweep.m` — runs multiple simulations with different initial predator populations

## Model

The model uses a simplified predator-prey system:

```text
dx/dt = alpha*x - beta*x*y
dy/dt = delta*x*y - gamma*y