function SaveAllFigures(saveFolder, fileFormat)
% SaveAllFigures - Saves all open MATLAB figures at once
%
% Usage:
%   SaveAllFigures('C:\MySimulationFigures', 'png')
%
% Inputs:
%   saveFolder - folder to save the figures
%   fileFormat - 'png', 'jpg', 'fig', 'pdf', etc.

if nargin < 2
    fileFormat = 'png'; % default format
end

if ~exist(saveFolder, 'dir')
    mkdir(saveFolder); % create folder if it doesn't exist
end

% Get all figure handles
figs = findall(0,'Type','figure');

% Save each figure
for k = 1:length(figs)
    filename = fullfile(saveFolder, sprintf('Figure_%d.%s', k, fileFormat));
    saveas(figs(k), filename);
end

fprintf('Saved %d figures to "%s" as %s.\n', length(figs), saveFolder, fileFormat);

end
