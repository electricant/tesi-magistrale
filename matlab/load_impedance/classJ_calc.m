clear all
close all

w = 2*pi*10e9;
RL = 50;
R = 20;


q = linspace(0.2,2);       
zL2 = 2/3*q*(2-j)./(1+j*(2-2/3*q));

% semilogx(q,abs(zL2),q, ones(1,length(q))*3/8*pi,'--')
% xlabel('q')
% ylabel('|Z_{L2\omega}|')
% grid on
% 
% figure
% semilogx(q,angle(zL2)/pi*180)
% xlabel('q')
% ylabel('\angle Z_{L2\omega} [\circ]')
% grid on

semilogx(q,real(zL2))
xlabel('q')
ylabel('\Re Z_{L2\omega}')
grid on

figure
semilogx(q,imag(zL2))
xlabel('q')
ylabel('\Im Z_{L2\omega} [\circ]')
grid on

figure
smith(zL2,1)

k = sqrt(q./(1+q));
Ls = RL/w./(1-k.^2);
Lp = R/RL*k.^2.*Ls;


figure 
semilogx(q,k)
xlabel('q')
ylabel('k')
grid on

figure 
semilogx(q,Ls/1e-9)
xlabel('q')
ylabel('L_s [nH]')
grid on

figure 
semilogx(q,Lp/1e-9)
xlabel('q')
ylabel('L_p [nH]')
grid on
