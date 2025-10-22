%
% Plot output power and efficiency for a class C amplifier
clear all;
close all;
clc;

% theta vector
theta = [0:0.05:2*pi];

% Compute efficiency
eff = 0.25 * (theta - sin(theta)) ./ (sin(theta / 2) - (theta/2).*cos(theta/2));

% compute power
pout = (theta - sin(theta)) ./ (1 - cos(theta/2));

% plot
plot(theta / pi, eff, 'k', 'linewidth', 3);
hold on;
plot(theta / pi, pout / 3.5, 'k--', 'linewidth', 3);
xlabel('Conduction angle / pi');
legend('Efficenza', 'Potenza');
grid on;
set(gca,'YTick',[0:0.1:1]);
set(gca,'YLim',[0 1.1]);
saveas(gcf, '../classC_curves.png');