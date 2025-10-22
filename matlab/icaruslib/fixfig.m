function fixfig(h,thickness,fontsize)
% FIXFIG reasonable figure properties for display and printing
% add to this ...

if nargin < 1
    h = gcf;
end

% white background
set(h, 'Color', [1 1 1]);

if nargin < 2
    thickness = 2;
end

% set line width
lines = findobj(h, 'Type', 'line');
set(lines, 'LineWidth', thickness);

% set axis line width

ax = get(h, 'CurrentAxes');
set(ax, 'LineWidth', 2);
%c = get(ax, 'children');
%for i=1:length(c)
   % eval('set(c(i), ''LineWidth'', thickness); disp(c(i));', 'disp(c(i)+0.5);');
%end

if nargin < 3
    fontsize=20;
end

set(gca,'FontSize',fontsize);