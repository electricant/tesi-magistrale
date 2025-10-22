% plot the second order impedance with varying q_s
clear all;
close all;
clc;

% path from which the functions are loaded (RFLIB)
addpath('../rflib');

% generating the clipping contour was very difficult
plot_z = csvread('../0.9contour.csv');

% qs definition
qs = [0.5:0.01:1.5];
%qs = [0.82:0.01:1.15];

% R = 1 Ohm
z2 = 2/3*qs*(2-i)./(1+i*(2-2/3*qs));

% Plot the contour
scCreate;
hc = plot(real(plot_z), imag(plot_z), 'k.');
hold on;

% plot second harmonic impedance
plot_z = (z2 - 1) ./ (z2 + 1);
hz = plot(real(plot_z), imag(plot_z), 'k--', 'linewidth', 2);

% pretty graph please
hl = legend([hc hz], {'0.9+j0.9 clipping contour', 'Z2(qs)'});
set(hl, 'Location', 'north');

% save
saveas(gcf, '../qs_contours.png');

% Coupling factor with varying qs
k = sqrt(qs ./ (1 + qs));

figure;
plot(qs, k, 'k', 'linewidth', 2);
xlabel('q_s');
ylabel('k');
grid on;
hold on;
grey = [.75 .75 .75];
rectangle('Position', [0.82 0.551 0.33 0.248], 'FaceColor', grey, 'EdgeColor', grey);
saveas(gcf, '../qs_k.png');

k_min = sqrt(0.82/1.82)
k_max = sqrt(1.15/2.15)