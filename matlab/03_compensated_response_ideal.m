% 03_compensated_response_ideal.m
% Closed-loop response with ideal phase-lead compensator.

clc; clear; close all;
s = tf('s');

% Plant model
G = 735350 / (s^3 + 197.1*s^2 + 7353*s);

% Ideal lead compensator
Tau = 0.0379;
Tau_p = 0.03032;
Kc = 0.28;
Gc = Kc * (Tau*s + 1) / (Tau_p*s + 1);

% Compensated unity-feedback closed-loop system
sys_c = feedback(Gc*G, 1);

figure;
step(sys_c);
grid on;
title('Compensated Step Response (Ideal Gc)');

info_c = stepinfo(sys_c, 'SettlingTimeThreshold', 0.05)
