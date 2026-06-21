% 02_lead_compensator_design.m
% Phase-lead compensator design parameters.

clc; clear; close all;
s = tf('s');

% Plant model
G = 735350 / (s^3 + 197.1*s^2 + 7353*s);

% Design targets
PO_target = 10;          % percent overshoot target
zeta = 0.591;            % approximate damping ratio for 10% overshoot
Ts_target = 0.15;        % 5% settling time target, seconds

% Desired dominant pole estimate
sigma = 30;
wd = 40.93;
desired_poles = [-sigma + 1j*wd, -sigma - 1j*wd]

% Lead compensator parameters
Tau = 0.0379;
Tau_p = 0.03032;
Kc = 0.28;

Gc = Kc * (Tau*s + 1) / (Tau_p*s + 1)

figure;
rlocus(Gc*G);
grid on;
title('Root Locus of Compensated System (Ideal Gc)');
