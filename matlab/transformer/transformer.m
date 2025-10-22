% Load S parameter simulator output and show transformer performance.
% Works both with matlab and Octave
close all;
clc;

% path from which the functions are loaded
addpath('../icaruslib');

% Input transformer
disp('Input transformer:');

a = readData('SinV2_viavia_a.s2p');
[f,S,Z,Y] = snp2m(a);
[c i_10G] = min(abs(f - 1e10));
[c i_20G] = min(abs(f - 2e10));

% Compute and display inductances
L1 = 50*imag(Z(:,1,1)) ./ (2 * pi * f);
L2 = 50*imag(Z(:,2,2)) ./ (2 * pi * f);

L1_10G = L1(i_10G)
L1_20G = L1(i_20G)
L2_10G = L2(i_10G)
L2_20G = L2(i_20G)

figure;
semilogx(f, L1*10e8, 'k-', 'linewidth', 2);
hold on;
semilogx(f, L2*10e8, 'k--', 'linewidth', 2);
grid on;
hl = legend('L1', 'L2');
set(hl, 'Location', 'northwest');
xlabel('Frequency [Hz]');
ylabel('Inductance [nH]');
saveas(gcf, '../xfrm_in_L.png');

% Compute and display quality factor
Q1 = imag(Z(:,1,1)) ./ real(Z(:,1,1));
Q2 = imag(Z(:,2,2)) ./ real(Z(:,2,2));

Q1_10G = Q1(i_10G)
Q1_20G = Q1(i_20G)
Q2_10G = Q2(i_10G)
Q2_20G = Q2(i_20G)

figure;
semilogx(f, Q1, 'k-', 'linewidth', 2);
hold on;
semilogx(f, Q2, 'k--', 'linewidth', 2);
grid on;
hl = legend('Q1', 'Q2');
set(hl, 'Location', 'northwest');
xlabel('Frequency [Hz]');
ylabel('Quality factor');
saveas(gcf, '../xfrm_in_Q.png');

% Compute and display n, k
n = sqrt(L2 ./ L1);
k = sqrt((imag(Z(:,1,2)) .* imag(Z(:,2,1))) ./ (imag(Z(:,1,1)) .* imag(Z(:,2,2))));

k_10G = k(i_10G)
k_20G = k(i_20G)

figure;
semilogx(f, k, 'k-', 'linewidth', 2);
grid on;
xlabel('Frequency [Hz]');
ylabel('k');
saveas(gcf, '../xfrm_in_k.png');

% Do the same for the output transformer
disp('Output transformer:');

a = readData('SoutV5_viavia_a.s2p');
[f,S,Z,Y] = snp2m(a);
[c i_10G] = min(abs(f - 1e10));
[c i_20G] = min(abs(f - 2e10));

% Compute and display inductances
L1 = 50*imag(Z(:,1,1)) ./ (2 * pi * f);
L2 = 50*imag(Z(:,2,2)) ./ (2 * pi * f);

L1_10G = L1(i_10G)
L1_20G = L1(i_20G)
L2_10G = L2(i_10G)
L2_20G = L2(i_20G)

figure;
semilogx(f, L1*10e8, 'k-', 'linewidth', 2);
hold on;
semilogx(f, L2*10e8, 'k--', 'linewidth', 2);
grid on;
hl = legend('L1', 'L2');
set(hl, 'Location', 'northwest');
xlabel('Frequency [Hz]');
ylabel('Inductance [nH]');
saveas(gcf, '../xfrm_out_L.png');

% Compute and display quality factor
Q1 = imag(Z(:,1,1)) ./ real(Z(:,1,1));
Q2 = imag(Z(:,2,2)) ./ real(Z(:,2,2));

Q1_10G = Q1(i_10G)
Q1_20G = Q1(i_20G)
Q2_10G = Q2(i_10G)
Q2_20G = Q2(i_20G)

figure;
semilogx(f, Q1, 'k-', 'linewidth', 2);
hold on;
semilogx(f, Q2, 'k--', 'linewidth', 2);
grid on;
hl = legend('Q1', 'Q2');
set(hl, 'Location', 'northwest');
xlabel('Frequency [Hz]');
ylabel('Quality factor');
saveas(gcf, '../xfrm_out_Q.png');

% Compute and display n, k
n = sqrt(L2 ./ L1);
k = sqrt((imag(Z(:,1,2)) .* imag(Z(:,2,1))) ./ (imag(Z(:,1,1)) .* imag(Z(:,2,2))));

k_10G = k(i_10G)
k_20G = k(i_20G)

figure;
semilogx(f, k, 'k-', 'linewidth', 2);
grid on;
xlabel('Frequency [Hz]');
ylabel('k');
saveas(gcf, '../xfrm_out_k.png');