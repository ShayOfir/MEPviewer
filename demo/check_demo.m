% CHECK_DEMO - analyse the synthetic recording and compare it with the expected values
%
% Run this from any folder. It needs the MEPviewer functions one folder up.

function check_demo

folder = fileparts(mfilename('fullpath'));
addpath(fileparts(folder));

results = analyse_demo(folder);
expected = dlmread(fullfile(folder,'expected_output.csv'), ',', 1, 0);

names = {'trial','amplitude (mV)','onset (ms)','offset (ms)','area (mV*ms)'};
for k = 1:numel(names)
    difference = max(abs(results(:,k) - expected(:,k)));
    if ~(difference < 1e-3)
        error('The %s values differ from expected_output.csv by up to %g', names{k}, difference);
    end
end
fprintf('The demo results match expected_output.csv (%d trials).\n', size(results,1));

end


function results = analyse_demo(folder)
data = loaddata(fullfile(folder,'results','demo01','demo01_left_hand'));
params = globalparameters;
params.samplerate = data.samplerate;
params.std = 2;

results = [];
blockstart = data.alldata.com(:,2);
blockend = [blockstart(2:end)-1; size(data.e,3)];
for b = 1:numel(blockstart)
    for trial = blockstart(b):blockend(b)
        r = calculateMeasuresTrial(data.e(:,:,trial), data.alldata.data, data.block{b}, ...
            params, [1 1], [1 2], 1, [-1 -1], [-1 -1], -100, 0);
        results(end+1,:) = [trial r.PeakToPeak(1) r.latency_semi_manual_ms(1) ...
            r.endpoint_ms(1) r.area(1)]; %#ok<AGROW>
    end
end
end
