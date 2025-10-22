% Plot some waveforms and compute output power and load values for some
% class B/J continuum waveforms
clear all;
close all;
clc;

% global parameters
VDC = 1;		% DC Voltage for the sinusiodal waveform
beta = 1;		% Value of beta parameter
alpha = 1;		% Value for parameter alpha
Iamp = 1;		% Amplitude [A] for the current waveform
f0 = 30E9;		% Fundamental frequency [Hz]
Tstop = 1.5 / f0;	% Stop time for the simulation. For correct results set it at
			% an integer multiple of 1/f0
Tsamples = 1E4;	% Number of samples for the time axis

% time vector
dt = Tstop/Tsamples;
t = [0:dt:Tstop - dt];
theta = 2*pi*f0*t;

% Current waveform on the load.
% The minus sign is due to the Fact that the drain current is opposite to the
% load current
I_theta = Iamp * cos(theta);
I_theta = I_theta .* (I_theta > 0);

% voltage waveform
V_theta = VDC * (1 - beta * cos(theta)) .* (1 + alpha * sin(theta));
Vl_peak = max(V_theta)

% plot voltage and current
plot(theta / pi, V_theta, 'k-', 'linewidth', 2.5);
hold on;
plot(theta / pi, I_theta, 'k--', 'linewidth', 2.5);
%legend('V_L', 'I_L');
grid on;
xlabel('Angle / \pi');
ylabel('Normalized Voltage & Current');
set([gca; findall(gca, 'Type','text')], 'fontsize', 18);
saveas(gcf, '../I_V.png');

% compute impedances for first and second harmonic
I1_c = (1 / Tsamples) * sum(I_theta .* e.^(-i*theta));
V1_c = (1 / Tsamples) * sum(V_theta .* e.^(-i*theta));
Z1 = V1_c / I1_c
Y1 = 1/Z1

I2_c = (1 / Tsamples) * sum(I_theta .* e.^(-i*2*theta));
V2_c = (1 / Tsamples) * sum(V_theta .* e.^(-i*2*theta));
Z2 = V2_c / I2_c
Y2 = 1/Z2

% Calculate and plot power
P = V_theta .* I_theta;
figure;
plot(t, P);
hold on;

% We now have also the Fourier transform coefficients for the first harmonic
% Compute the Complex power at the fundamental frequency
% see also:
% https://en.wikipedia.org/wiki/AC_power
P1_c = V1_c * conj(I1_c);
P1 = real(P1_c); % Only the real part is transferred to the load
P1_dBm = 10 * log10(P1 * 1000);
plot([0,Tstop], [P1, P1], 'k');
legend('P(t)', ['P_1 = ', num2str(P1), 'W', ' (', num2str(P1_dBm), 'dBm)']);
xlabel('Time [s]');
ylabel('Power [W]');
axis([0 Tstop 0 inf]);
saveas(gcf, '../power.png');
