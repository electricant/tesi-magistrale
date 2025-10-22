function Sdiff = sfour2sdiff(S,p)

%% the input vector p indicates the order of the 4-ports
%% 
%% the routine assumes that the differential port #1 is
%% defined by single-ended ports p(1) and p(2) and that 
%% the differential port #2 is defined by single-ended ports
%% p(3) and p(4) 
%% further, it assumes that p(1) and p(3) are the positive 
%% terminals of differential ports #1 and #2, respectively

if nargin == 1
   p = [1 2 3 4];    
end

Sdiff(:,1,1) = 0.5*(S(:,p(1),p(1))-S(:,p(2),p(1))-S(:,p(1),p(2))+S(:,p(2),p(2)));
Sdiff(:,1,2) = 0.5*(S(:,p(1),p(3))-S(:,p(2),p(3))-S(:,p(1),p(4))+S(:,p(2),p(4)));
Sdiff(:,2,1) = 0.5*(S(:,p(3),p(1))-S(:,p(4),p(1))-S(:,p(3),p(2))+S(:,p(4),p(2)));
Sdiff(:,2,2) = 0.5*(S(:,p(3),p(3))-S(:,p(4),p(3))-S(:,p(3),p(4))+S(:,p(4),p(4)));