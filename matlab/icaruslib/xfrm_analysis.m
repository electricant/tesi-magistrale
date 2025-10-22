function xfrm_analysis(filename,f,S,Z0)

if nargin <4 
    Z0=50;
end

if nargin == 1
    a = readData(filename);
    [f,S,Z,Y] = snp2m(a);
    if strfind(filename,'.s4p')
        Sl = sfour2sdiff(S); 
        %% this changes Z0 to 100 Ohm
        Y = s2y(Sl)/2; 
        Z = s2z(Sl)*2;
    end
else
    Y = s2y(S)/(Z0/50);
    Z = s2z(S)*(Z0/50);
end

%a = readData(filename);
%[f,S,Z,Y] = snp2m(a);

k = (1-abs(S(:,1,1)).^2-abs(S(:,2,2)).^2+abs(S(:,1,1).*S(:,2,2)-S(:,1,2).*S(:,2,1)).^2)./(2*abs(S(:,1,2).*S(:,2,1)));
Gmax = abs(S(:,2,1)./S(:,1,2)).*sqrt(k-sqrt(k.^2-1));

subplot(2,2,1)
semilogx(f/1e9,50*imag(Z(:,1,1))./f/2/pi/1e-9,f/1e9,50*imag(Z(:,2,2))./f/2/pi/1e-9,'--r')
ylabel('Lp -    Ls --   [nH]')
grid

subplot(2,2,2)
semilogx(f/1e9,imag(Z(:,1,1))./real(Z(:,1,1)),f/1e9,imag(Z(:,2,2))./real(Z(:,2,2)),'--r')
ylabel('Qp -   Qs --')
grid

subplot(2,2,3)
semilogx(f/1e9,sqrt(imag(Z(:,1,1))./imag(Z(:,2,2))),...
    f/1e9, sqrt(imag(Z(:,1,1))./imag(Z(:,2,2))).*(abs(imag(Z(:,1,2))))./(sqrt(imag(Z(:,2,2)).*imag(Z(:,1,1)))),'--r')
ylabel('n -   n \cdot k --')
maxy(3)
grid

subplot(2,2,4)
semilogx(f/1e9,(abs(imag(Z(:,1,2))))./(sqrt(imag(Z(:,2,2)).*imag(Z(:,1,1)))),...
    f/1e9,(abs(real(Z(:,1,2))))./(sqrt(real(Z(:,2,2)).*real(Z(:,1,1)))),'--r',...
    f/1e9,Gmax,'-.g')
maxy(1.2);
ylabel('k_\Im -   k_\Re --   G_{max} -.')
grid

tmp = sign(imag(Z(1,1,2))./(sqrt(imag(Z(1,2,2)).*imag(Z(1,1,1)))));
if tmp>0 
    fprintf('POSITIVE coupling coefficient\n')
else
    fprintf('NEGATIVE coupling coefficient\n')
end