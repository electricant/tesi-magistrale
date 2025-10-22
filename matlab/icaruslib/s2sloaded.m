function Sloaded = s2sloaded(S,k,G_l)

%% k is the number of the loaded port
%% G_l is the load reflection coefficient

S = permute(S,[2 3 1]);

sz = size(S);
n = sz(2);
if length(sz)>2
    lf = sz(3);
else 
    lf=1;
end
I = eye(n);

A = [I(1:k-1,:); I(k+1:end,:)];
B = [I(:,1:k-1) I(:,k+1:end)];


for f=1:lf
    
    g = G_l(f)./(1-S(k,k,f)*G_l(f));
    M = [I(:,1:k-1) S(:,k,f)*g I(:,k+1:end)];
    
    Sloaded(f,:,:) = A*M*S(:,:,f)*B;
    
end