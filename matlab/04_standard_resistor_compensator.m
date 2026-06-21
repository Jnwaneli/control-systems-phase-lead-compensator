% 04_standard_resistor_compensator.m
% Practical compensator based on selected standard component values.

clc; clear; close all;
s = tf('s');

% Plant model
G = 735350 / (s^3 + 197.1*s^2 + 7353*s);

% Standard component values
R1 = 39e3;
R2 = 150e3;
R3 = 10e3;
R4 = 2.8e3;
C1 = 1e-6;

% Derived practical lead parameters
Tau_std = R1*C1;                 % zero time constant
z_std = 1/Tau_std;               % zero magnitude
p_std = z_std * (1 + R1/R2);     % pole magnitude from lead network relation
Tau_p_std = 1/p_std;             % pole time constant
Kc_std = R4/R3;                  % inverting amplifier gain magnitude

Gc_std = Kc_std * (Tau_std*s + 1) / (Tau_p_std*s + 1)

sys_std = feedback(Gc_std*G, 1);

figure;
step(sys_std);
grid on;
title('Compensated Step Response with Standard Component Values');

info_std = stepinfo(sys_std, 'SettlingTimeThreshold', 0.05)
