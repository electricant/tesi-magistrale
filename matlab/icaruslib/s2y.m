function Y= s2y(S)

l = size(S,2);
if length(size(S)) > 2
    for k=1:size(S,1),
        tmp(:,:) = S(k,:,:);
        Y(k,:,:) = (eye(l)+tmp)\(eye(l)-tmp);
    end
else
    Y = (eye(l)+S)\(eye(l)-S);
end