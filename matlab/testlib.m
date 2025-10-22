% Octave/MATLAB file to test the wonderful rf library.
% see also:
% http://rf.helpingcreate.com/cgi-bin/octave.pl?page_name=examples
%
% This example simply plots a point and a circle and stability circles for an
% S-parameter matrix

% path from which the functions are loaded
addpath('./rflib');

% Inputs
% Specify an impedance and normalize it
Zo = 50;
Z1 = 10-20i;
z1 = Z1/Zo;

% Specify location of circle in polar form
circle_center_mag = 0.6;
circle_center_ang = 50;
circle_radius = 0.2;
circle_color = 'b';

% Store s-parameters in 2x2 matrix called "s"
% Converting to rectanguar form allows parameters
% to be stored in 2x2 matrix instead of 2x4 matrix
s(1,1) = ptor(0.502,-172.55);
s(2,1) = ptor(4.693,57.94);
s(1,2) = ptor(0.092,11.46);
s(2,2) = ptor(0.371,-100.53);

% Create a smith chart
scCreate;

% Plot input and output stability circles
plotStabilityCircles(s)

% Plot a normalized impedance point
scAddPoint(z1);

% Plot a circle
scAddCircle(circle_center_mag,circle_center_ang,circle_radius,circle_color);

% Tell the plot nothing will be added
hold off;