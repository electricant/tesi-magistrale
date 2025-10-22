% Bode plot of the impedance calculated with 'Bevi 2' method.
% TO BE RUN WITH MATLAB!
close all;
clc;

% Parameters
omega0 = 2*pi*10E9;
C0 = 1.66E-12;
L1 = 159E-12;
L2 = 153E-12;
R = 10;

% numerator
Hnum = tf([L2*L1 L2*R 0], 1)
% denominator
Hden = tf(1, [L2*L1*C0 L2*C0*R (L2+L1) R])
% global impedance
Hz = Hnum * Hden

hb = bodeplot(Hz);
grid on;
setoptions(hb, 'FreqUnits','Hz');
hl = findobj(gcf,'type','line');
set(hl, 'linewidth', 2);
set(hl, 'color', 'k');
saveas(gcf, '../bode_bevi2.png');

pi4 = pi / 4
pi2 = pi / 2
%angle0 = angle(Hz(omega0))
%angle_b = angle(Hz(omega0*0.95))
%angle_e = angle(Hz(omega0*1.05))
%angle1 = angle(Hz(2*omega0))

%R0 = real(Hz(omega0))
%Rbegin = real(Hz(omega0*0.95))
%Rend = real(Hz(omega0*1.05))
%R1 = real(Hz(2*omega0))
