%% Parameters for SEPIC Voltage Control Example
% 
% This example shows how to control the output voltage of a single-ended 
% primary-inductor converter (SEPIC). The SEPIC is a form of DC-DC 
% converter designed to deliver a regulated positive output voltage, 
% regardless of whether the input voltage is higher, equal to, or lower 
% than the intended output voltage. The Control subsystem adjusts the 
% duty cycle of the semiconductor switch to regulate the output of the 
% SEPIC. To adjust the duty cycle, the Control subsystem uses a PI-based 
% control algorithm. The input voltage is constant throughout the 
% simulation. A resistor provides the load for the system. The total 
% simulation time is 0.1 seconds.

% Copyright 2023 The MathWorks, Inc.

%% Input Voltage
Vin = 12.07;

%% SEPIC LV circuit

L1_Ind = 470;  % Inductance L1 (uH)
L1_Res = 0.28; % Series resistance L1 (Ohm)
L1_Tol = 15;   % Tolerance L1 (%)

L2_Ind = 330;  % Inductance L2 (uH)
L2_Res = 0.23; % Series resistance L2 (Ohm)
L2_Tol = 15;   % Tolerance L2 (%)

R9_Res = 0.1;  % Resistance R9 (Ohm)
R9_Tol = 1;    % Tolerance R9 (%)

PR1_Res = 1000; % Resistance PR1 (Ohm)
PR1_Tol = 5;    % Tolerance PR1 (%)

Rload_Res = 101.1; % Load resistance (Ohm)
Rload_tol = 1;     % Tolerance load resistance (%)

C1C13_Cap = 660; % Capacitance C1C13 (uF)
C1C13_Tol = 20;  % Tolerance C1C13 (%)

C2C3_Cap = 940; % Capacitance C2C3 (uF)
C2C3_Tol = 20;  % Tolerance C2C3 (%)

C4C5_Cap = 940; % Capacitance C4C5 (uF)
C4C5_Tol = 20;  % Tolerance C4C5 (%)

D1_Vf = 0.6;     % Diode forward voltage (V)
D1_Rs = 0.3117;  % Diode On resistance (Ohm)

S1_Rds = 0.22; % Switch On-state resistance (Ohm)
S1_Vth = 4;    % Switch threshold voltage (V)

%% Controller Parameters
FPWM     = 100e3;  % PWM Switching frequency (Hz)
TsModel  = 1/FPWM; % Control sample time (s)
Kp       = 0.03;   % Controller proportional gain
Ki       = 3;      % Controller integral gain
dcMax    = 0.95;   % Maximum duty cycle
PWM_Volt = 12;     % Amplitude of PWM stage voltage