function S = y2s(Y)

l = size(Y,2);
if length(size(Y)) > 2
    for k=1:size(Y,1),
        tmp(:,:) = Y(k,:,:);
        S(k,:,:) = (eye(l)+tmp)\(eye(l)-tmp);
    end
else
    S = (eye(l)+Y)\(eye(l)-Y);
end