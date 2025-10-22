% Compute transistor size and show a fancy Gummel plot
% For better results run with matlab
clear all;
close all;
clc;

% Load results
data = csvread('ib-ic.csv', 1, 0);

Vbe = data(:, 1);
Ib_log = log10(abs(data(:, 2))); % Ib is sometimes negative
Ic_log = log10(data(:, 4));

plot(Vbe, Ic_log, 'b', 'linewidth', 2);
hold on;
plot(Vbe, Ib_log, 'g', 'linewidth', 2);
grid on;
axis([0.3 1.2 -13 -1]);
set(gca, 'xtick', [0.4:0.2:1.2]);
hl = legend('log10(Ic)', 'log10(Ib)');
xlabel('VBE [V]');
ylabel('log10(Ib,c)');
set(hl, 'Location', 'southeast');

% Ideally the current is esponential. Use a linear fit and plot it
fitStart = 340;
fitEnd = 345;
Pb = polyfit(Vbe(fitStart:fitEnd), Ib_log(fitStart:fitEnd), 1);
Ib_fit = Vbe * Pb(1) + Pb(2);
Pc = polyfit(Vbe(fitStart:fitEnd), Ic_log(fitStart:fitEnd), 1);
Ic_fit = Vbe * Pc(1) + Pc(2);
hold on;
plot(Vbe, Ib_fit, 'k--', 'linewidth', 1);
hold on;
plot(Vbe, Ic_fit, 'k--', 'linewidth', 1);

% Add a rectrangle for defining regions
grey = [0 0 0 0.25];
rectangle('Position', [0.55 -12.98 0.3 12], 'FaceColor', grey, 'EdgeColor', grey);
text(0.36, -1.5, 'Region I', 'fontsize', 14);
text(0.65, -1.5, 'Region II', 'fontsize', 14);
text(0.95, -1.5, 'Region III', 'fontsize', 14);
saveas(gcf, '../gummel_plot.png');

% Now that the plot is ready it's time to find out the transistor size
Vbe_max = 0.9; % desired maximum Vbe
Ic_max = 0.4;   % peak collector current

[c index] = min(abs(Vbe - Vbe_max));
Ic_small = 10^Ic_log(index);

disp('scale factor');
N = Ic_max / Ic_small
% Icq is 1% the peak (which in our transistor is the maximum)
Icq = Ic_small / 100;
Vbeq = (log10(Icq) - Pc(2)) / Pc(1) % inverse from fit
