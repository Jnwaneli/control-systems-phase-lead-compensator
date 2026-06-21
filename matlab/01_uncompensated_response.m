% 01_uncompensated_response.m
% Control Systems Final Project
% Uncompensated unity-feedback response for the analog plant.

clc; clear; close all;
s = tf('s');

% Plant model from analog op-amp/RC process
G = 735350 / (s^3 + 197.1*s^2 + 7353*s);

% Unity-feedback closed-loop system
sys_u = feedback(G, 1);

% Step response
figure;
step(sys_u);
grid on;
title('Uncompensated Step Response');

% 5% settling-time threshold
info_u = stepinfo(sys_u, 'SettlingTimeThreshold', 0.05)

% Root locus
figure;
rlocus(G);
grid on;
title('Root Locus of Uncompensated System');
