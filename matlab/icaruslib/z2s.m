function S = z2s(Z)

l = size(Z,2);
if length(size(Z)) > 2
    for k=1:size(Z,1),
        tmp(:,:) = Z(k,:,:);
        S(k,:,:) = (tmp+eye(l)+tmp)\(tmp-eye(l));
    end
else
    S = (Z+eye(l))\(Z-eye(l));
end