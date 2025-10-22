% draw harmonic clipping contours for a given V1r, V1q
clear all;
close all;
clc;

page_screen_output(0);
page_output_immediately(1);

% path from which the functions are loaded (RFLIB)
addpath('./rflib');

% Parameters
V1r = 0.9;
V1q = 0.9;
N = 5E2;           % Number of samples for each variable
r_diff_max = 3E-3; % maximum allowed difference between V1r desired and computed
q_diff_max = 3E-3; % as above but with V1q
Nz = 5E2;         % maximum number of points used to compute impedance

% Compute swept vectors
beta = [-1: 2/N: 1];
gamma = [0: 2*pi/N: 2*pi];
delta = [0: 2*pi/N: 2*pi];

% filter out invalid values of beta, gamma and delta
valid = [];
n = 0;

for b = beta
	for c = gamma
		for d = delta
			V1r_c = (b * sin(c) - cos(d)) / (1 - 0.5 * b * sin(c - d));
			r_diff = abs(V1r_c - V1r);

			if (r_diff <= r_diff_max)
				V1q_c = (b*cos(c)+sin(d)) / (1 - 0.5 * b * sin(c - d));
				q_diff = abs(V1q_c - V1q);
				if (q_diff <= q_diff_max)
					valid = [valid; [b, c, d]];
					n++;
					disp(n);
				end
			end
			if n > Nz
				break;
			end
		end
		if n > Nz
			break;
		end
	end
	if n > Nz
		break;
	end
end

% compute V2r and V2q from valid
V2r = -0.5 * valid(:,1) .* sin(valid(:,2) + valid(:,3)) ./ (1 -0.5 * valid(:,1) .* sin(valid(:,2) - valid(:,3)));
V2q = -0.5 * valid(:,1) .* cos(valid(:,2) + valid(:,3)) ./ (1 -0.5 * valid(:,1) .* sin(valid(:,2) - valid(:,3)));

% compute Z2 impedance
Z2 = -0.25 * 3 * pi * (V2r + i*V2q);

% plot Z2 as a curve on a Smith chart
plot_z = (Z2 - 1) ./ (Z2 + 1);
scCreate;
plot(real(plot_z), imag(plot_z), '.');
saveas(gcf, '../clipping_contour.png');
