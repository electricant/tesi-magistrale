% path from which the functions are loaded (RFLIB)
addpath('../rflib');

% Do not clear anything generating the clipping contour was very difficult
load('../saved-contour');

% Frequency vector
F_0 = 10E9;
Fmin = 0.9*F_0;
Fmax = 1.1*F_0;
dF   = 10E6;
F = [Fmin: dF: Fmax];
omega = 2*pi*F;

% Load impedance defnition
C0 = 618.7E-15;
L1 = 133.6E-12;
RL = 4.9;
Ropt = 10;

% Load impedance calculation
Z1 = (RL + i*omega*L1) / (1 + i*omega*RL*C0 - (omega.^2)*C0*L1);
z1 = Z1 ./ Ropt; % normalize

% second harmonic
Z2 = (RL + i*2*omega*L1) / (1 + i*2*omega*RL*C0 - (omega.^2)*C0*L1*4);
z2 = Z2 ./ Ropt;

% Plot the contour once again
scCreate;
hc = plot(real(plot_z), imag(plot_z), '.');
hold on;

% plot the first harmonic impedance
plot_z = (z1 - 1) ./ (z1 + 1);
hz1 = plot(real(plot_z), imag(plot_z), 'r.');
hold on;

% Plot the second harmonic impedance
plot_z = (z2 - 1) ./ (z2 + 1);
hz2 = plot(real(plot_z), imag(plot_z), 'g.');
legend([hc hz1 hz2], {'clipping contour', 'Z1', 'Z2'});
saveas(gcf, '../load_smith.png');
