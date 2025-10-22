function [f,S,Z,Y] = snp2m(a)

f = a{1}{3}(:,1);
data = a{1}{3}(:,2:end);
n = sqrt(size(data,2)/2);

str = a{1}{2};
for cnt=1:3
    [format,str] = strtok(str);
    if cnt==1
        if (strcmpi(format,'ghz'))
            f = f*1e9;
        end
    end
end

cnt = 1;
for cnt_j=1:n
    for cnt_i=1:n
        if (strcmpi(format,'ri'))
            S(cnt_j,cnt_i,:) = data(:,cnt)+j*data(:,cnt+1);
            cnt = cnt + 2;
        elseif (strcmpi(format,'ma'))
            S(cnt_j,cnt_i,:) = data(:,cnt).*exp(j*data(:,cnt+1)/180*pi);
            cnt = cnt + 2;
        elseif (strcmpi(format,'db'))
            S(cnt_j,cnt_i,:) = 10.^(data(:,cnt)/20).*exp(j*data(:,cnt+1)/180*pi);
            cnt = cnt + 2;
        end
    end
end

S = permute(S,[3 1 2]);
if n==2 
    Stmp = S;
    S(:,1,2) = Stmp(:,2,1);
    S(:,2,1) = Stmp(:,1,2);
end
Z = s2z(S);
Y = s2y(S);
