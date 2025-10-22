% Plot figures of merit starting from CSV data
close all;
clear variables;
clc;

% PAE
data80 = csvread('80deg/tbPowerAmpFull-pss_PAE.csv', 1, 0);
data27 = csvread('27deg/pae.csv', 1, 0);
Pin = data80(:,1);
pae27 = data27(:,2);
pae80 = data80(:,2);

figure;
plot(Pin, pae27, 'k-', 'linewidth', 2);
grid on;
set(gca, 'FontSize', 12);
hl = legend('27°C');
xlabel('Input power [dBm]');
ylabel('PAE [%]');
set(hl, 'Location', 'northwest');
text(-15, 32, ['Maximum PAE = ', num2str(max(pae27), 3), '%'], 'fontsize', 14);
saveas(gcf, '../real_pae27.png');

figure;
hold on
plot(Pin, pae80, 'k-', 'linewidth', 2);
grid on;
set(gca, 'FontSize', 12);
hl = legend('80°C');
xlabel('Input power [dBm]');
ylabel('PAE [%]');
set(hl, 'Location', 'northwest');
text(-15, 32, ['Maximum PAE = ', num2str(max(pae80), 3), '%'], 'fontsize', 14);
saveas(gcf, '../real_pae80.png');

% Output power
data80 = csvread('80deg/tbPowerAmpFull-pss_outpower.csv', 1, 0);
data27 = csvread('27deg/pout.csv', 1, 0);
Pin = data80(:,1);
pout27 = data27(:,2);
pout80 = data80(:,2);

figure;
plot(Pin, pout27, 'k-', 'linewidth', 2);
hl = legend('27°C');
set(hl, 'Location', 'northwest');
grid on;
set(gca, 'FontSize', 12);
xlabel('Input power [dBm]');
ylabel('Output ower [dBm]');

% 1dB compression point
fitStart = 1;
fitEnd = 3;
pf = polyfit(Pin(fitStart:fitEnd), pout27(fitStart:fitEnd), 1);
pout_fit = Pin * pf(1) + (pf(2) - 1);

hold on;
plot(Pin, pout_fit, 'k-.');

[c comp_i] = min(abs(pout27 - pout_fit));

text(-13, 26, ['1dB compression point = ', num2str(pout27(comp_i), 2), 'dBm'],
 'fontsize', 14);
saveas(gcf, '../real_pout27.png');

figure;
plot(Pin, pout80, 'k-', 'linewidth', 2);
hl = legend('80°C');
set(hl, 'Location', 'northwest');
grid on;
set(gca, 'FontSize', 12);
xlabel('Input power [dBm]');
ylabel('Output ower [dBm]');

% 1dB compression point
fitStart = 1;
fitEnd = 3;
pf = polyfit(Pin(fitStart:fitEnd), pout80(fitStart:fitEnd), 1);
pout_fit = Pin * pf(1) + (pf(2) - 1);

hold on;
plot(Pin, pout_fit, 'k-.');

[c comp_i] = min(abs(pout80 - pout_fit));

text(-13, 26, ['1dB compression point = ', num2str(pout80(comp_i), 2), 'dBm'],
 'fontsize', 14);
saveas(gcf, '../real_pout80.png');

% Power gain
data80 = csvread('80deg/tbPowerAmpFull-pss_powgain.csv', 1, 0);
data27 = csvread('27deg/gain.csv', 1, 0);
Pin = data80(:,1);
gp27 = data27(:,2);
gp80 = data80(:,2);

figure;
plot(Pin, gp27, 'k-', 'linewidth', 2);
hold on
plot(Pin, gp80, 'k--', 'linewidth', 2);
grid on;
set(gca, 'FontSize', 12);
hl = legend('27°C', '80°C');
xlabel('Input power [dBm]');
ylabel('Power gain');
set(hl, 'Location', 'northwest');
saveas(gcf, '../real_gp.png');

% Output phase
data80 = csvread('80deg/tbPowerAmpFull-pss_ampm.csv', 1, 0);
data27 = csvread('27deg/ampm.csv', 1, 0);
Pin = data80(:,1);
phase27 = data27(:,2);
phase80 = data80(:,2);

figure;
plot(Pin, phase27, 'k-', 'linewidth', 2);
hold on
plot(Pin, phase80, 'k--', 'linewidth', 2);
grid on;
set(gca, 'FontSize', 12);
hl = legend('27°C', '80°C');
xlabel('Input power [dBm]');
ylabel('Output phase [deg]');
set(hl, 'Location', 'northwest');
text(-12, -151.5, ['Variation = ', num2str(max(phase27) - min(phase27)), 'deg'],
  'fontsize', 14);
saveas(gcf, '../real_phase.png');
