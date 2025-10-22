%
% Plot load lines for class B and class J amplifiers
clear all;
close all;
clc;

% load transistor curves
csv = csvread('icq.csv',1,0);

% parameters
Vdc = 1;        % DC value for the voltage
Idc = 1;        % DC value for the current
f0 = 30E9;		% Fundamental frequency [Hz]
Tstop = 2 / f0;	% Stop time for the simulation. For correct results set it at
			    % an integer multiple of 1/f0
Tsamples = 1E3;	% Number of samples for the time axis

% time vector
dt = Tstop/Tsamples;
t = [0:dt:Tstop - dt];
theta = 2*pi*f0*t;

% Drain current (the same for each class)
I_theta = Idc * cos(theta);
I_theta = I_theta .* (I_theta > 0);

% voltage waveforms
Vj = Vdc * (1 - cos(theta)) .* (1 + sin(theta));
Vb = Vdc * (1 - cos(theta));

% plot class B
plot(Vb, I_theta, 'k', 'linewidth', 3);
hold on;
plot(csv(:,1), csv(:,2), 'k');
hold on;
plot(csv(:,1), csv(:,3), 'k');
hold on;
plot(csv(:,1), csv(:,4), 'k');
hold on;
plot(csv(:,1), csv(:,5), 'k');
hold on;
plot(csv(:,1), csv(:,6), 'k');
xlabel('V_{CE} [V]');
ylabel('I_C [A]');
saveas(gcf, '../loadline_B.png');

figure;
plot(theta / pi, Vb, 'k', 'linewidth', 3);
hold on;
plot(theta / pi, I_theta, 'k--', 'linewidth', 3);
ylabel('V_{CE}, I_C');
xlabel('angle / pi');
saveas(gcf, '../waveform_B.png');

% plot class J
figure;
plot(Vj, I_theta, 'k', 'linewidth', 3);
hold on;
plot(csv(:,1), csv(:,2), 'k');
hold on;
plot(csv(:,1), csv(:,3), 'k');
hold on;
plot(csv(:,1), csv(:,4), 'k');
hold on;
plot(csv(:,1), csv(:,5), 'k');
hold on;
plot(csv(:,1), csv(:,6), 'k');
xlabel('V_{CE} [V]');
ylabel('I_C [A]');
saveas(gcf, '../loadline_J.png');