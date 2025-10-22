function Sout = sZ0in2sZ0out(Sin, Z0_in, Z0_out)

zin = sqrt(diag(Z0_in));
yout = inv(sqrt(diag(Z0_out)));

l = size(Sin,2);
if length(size(Sin)) > 2
    for k=1:size(Sin,1),
        tmp(:,:) = Sin(k,:,:);
        Sout(k,:,:) = z2s(yout*zin*s2z(tmp)*zin*yout);
    end
else
    Sout = z2s(yout*zin*s2z(Sin)*zin*yout);
end