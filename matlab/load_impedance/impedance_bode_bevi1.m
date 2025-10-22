clear all;
close all;
clc;

pkg load control;

% Parameters

omega0 = 2*pi*10E9;
C0 = 618.7E-15;
L1 = 133.6E-12;
RL = 4.9;

% numerator
Hnum = tf([L1 RL], 1)
% denominator
Hden = tf(1, [L1*C0 C0*RL 1])
% global impedance
Hz = Hnum * Hden

bode(Hz);

pi4 = pi / 4
pi2 = pi / 2
angle0 = angle(Hz(omega0))
angle_b = angle(Hz(omega0*0.95))
angle_e = angle(Hz(omega0*1.05))
angle1 = angle(Hz(2*omega0))

R0 = real(Hz(omega0))
Rbegin = real(Hz(omega0*0.95))
Rend = real(Hz(omega0*1.05))
R1 = real(Hz(2*omega0))
