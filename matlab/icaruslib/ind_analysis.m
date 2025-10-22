function ind_analysis(filename,f,S)

if nargin == 1
    a = readData(filename);
    [f,S,Z,Y] = snp2m(a);
    if strfind(filename,'.s3p')
        Sl = s2sloaded(S,3,ones(1,size(S,1))');
        Y = s2y(Sl)/50;
        Z = s2z(Sl)*50;
    end
    Z = Z*50;
    Y = Y/50;
else
    Y = s2y(S)/50;
    Z = s2z(S)*50;
end

subplot(3,1,1)
semilogx(f/1e9,imag(-1./Y(:,1,2))./f/2/pi/1e-9,f/1e9,imag(1./Y(:,1,1))./f/2/pi/1e-9,'--r',...
    f/1e9,imag(1./Y(:,2,2))./f/2/pi/1e-9,'-.g')
ylabel('L_{eq} - L_{11} -- L_{22} -. [nH]')
grid

subplot(3,1,2)
semilogx(f/1e9,real(-1./Y(:,1,2)))
ylabel('R_{eq} \Omega')
grid

subplot(3,1,3)
semilogx(f/1e9,imag(1./Y(:,1,1))./real(1./Y(:,1,1)),...
    f/1e9,imag(1./Y(:,2,2))./real(1./Y(:,2,2)),'-.g',...
    f/1e9,imag(Z(:,1,1)+Z(:,2,2)-2*Z(:,1,2))./real(Z(:,1,1)+Z(:,2,2)-2*Z(:,1,2)),'--r')
ylabel('Q   -11 -.22 --diff')
xlabel('Frequency [GHz]')
grid