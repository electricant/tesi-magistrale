clear all;
close all;

% path from which the functions are loaded (RFLIB)
addpath('./rflib');

% Generating the clipping contour was very difficult
load('../saved-contour');

% Most of the work has already been done in clipping_contours.m

% compute, starting from alpha, beta and gamma the resulting voltage waveform
f0 = 30E9;		% Fundamental frequency [Hz]
Tstop = 1 / f0;	% Stop time for the simulation. For correct results set it at
			% an integer multiple of 1/f0
Tsamples = 1E3;	% Number of samples for the time axis

% time vector
dt = Tstop/Tsamples;
t = [0:dt:Tstop - dt];
theta = 2*pi*f0*t;

V_theta = 1 + V1r*cos(theta) + V1q*sin(theta) + V2r*cos(2*theta) + V2q*sin(2*theta);
plot(theta / pi, V_theta, 'k');
grid on;
xlabel('Angle / \pi');
ylabel('V_L / V_{bias}');
saveas(gcf, '../V_sweep.png');

% For each voltage waveform extract its maximum
Vmax = max(max(V_theta));

