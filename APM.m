close all;
clear;
clc;

syms T m g real;
syms psi phi theta real;

% %% rotation matrix
% Rpsi = [cos(psi),-sin(psi),0;
% 	  sin(psi), cos(psi),0;
% 	       0,      0,1;];
%

% copter
% theta = deg2rad(-78.49);
% phi = deg2rad(-3.66);
% g = 9.81;
% m = 3.6;
% a_b = [-10.347;-0.095;-3.599];
% rpm0 = 17671;
% rpm1 = 17542;
% rpm2 = 17485;
% rpm3 = 17485;
% 
% Rtheta = [cos(theta),0,sin(theta);
% 	       0,1,     0;
% 	 -sin(theta),0,cos(theta);];
% 
% Rphi = [1,     0,      0;
% 	  0,cos(phi),-sin(phi);
% 	  0,sin(phi), cos(phi);];
% 
% f0 = linear_interpolation(rpm0,17292,18593,1367e-3,1571e-3);
% f1 = linear_interpolation(rpm1,17292,18593,1367e-3,1571e-3);
% f2 = linear_interpolation(rpm2,17292,18593,1367e-3,1571e-3);
% f3 = linear_interpolation(rpm3,17292,18593,1367e-3,1571e-3);
% F_thrust_b = [0;0;-(f0+f1+f2+f3)*g]
% R = Rtheta*Rphi;
% a_w = R*a_b + [0;0;g]%世界系的加速度
% F_total_w = a_w*m%世界系的合外力
% F_thrust_w = R*F_thrust_b%世界系的推力
% G = [0;0;m*g]%世界系的重力
% F_ae_w = F_total_w - G - F_thrust_w%世界系的空气动力

% plane
% theta = deg2rad(3.41);
% phi = deg2rad(-0.86);
% g = 9.81;
% m = 4.4;
% a_b = [8.431;13.836;-4.470];
% rpm0 = 20114;
% rpm1 = 21271;
% rpm2 = 23171;
% rpm3 = 22442;
% 
% Rtheta = [cos(theta),0,sin(theta);
% 	       0,1,     0;
% 	 -sin(theta),0,cos(theta);];
% 
% Rphi = [1,     0,      0;
% 	  0,cos(phi),-sin(phi);
% 	  0,sin(phi), cos(phi);];
% 
% f0 = linear_interpolation(rpm0,19688,20735,1765e-3,1956e-3);
% f1 = linear_interpolation(rpm1,20735,21664,1956e-3,2146e-3);
% f2 = linear_interpolation(rpm2,22608,23381,2325e-3,2519e-3);
% f3 = linear_interpolation(rpm3,21664,22608,2146e-3,2325e-3);
% F_thrust_b = [(f0+f1+f2+f3)*g;0;0]
% R = Rtheta*Rphi;
% a_w = R*a_b + [0;0;g]%世界系的加速度
% F_total_w = a_w*m%世界系的合外力
% F_thrust_w = R*F_thrust_b%世界系的推力
% G = [0;0;m*g]%世界系的重力
% F_ae_w = F_total_w - G - F_thrust_w%世界系的空气动力

% TECS
% 核心公式 (单行代码)
g = 9.8;
h_dem = 34.1;
h_est = 32.7;
V_dem = 45.3;
V_est = 44.2;
STE_error = (h_dem - h_est) * g + 0.5*(V_dem^2 - V_est^2)
