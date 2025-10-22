function Z= s2z(S)

l = size(S,2);
if length(size(S)) > 2
    for k=1:size(S,1),
        tmp(:,:) = S(k,:,:);
        Z(k,:,:) = (eye(l)-tmp)\(eye(l)+tmp);
    end
else
    Z = (eye(l)-S)\(eye(l)+S);
end