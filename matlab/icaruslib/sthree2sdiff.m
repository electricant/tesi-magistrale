function Sdiff = sthree2sdiff(S)

Sdiff(:,1,1) = S(:,1,1);
Sdiff(:,1,2) = 1/sqrt(2)*(S(:,1,2)-S(:,1,3));
Sdiff(:,2,1) = 1/sqrt(2)*(S(:,2,1)-S(:,3,1));
Sdiff(:,2,2) = 0.5*(S(:,2,2)-S(:,2,3)-S(:,3,2)+S(:,3,3));