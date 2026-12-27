% MAKE_DEMO_DATA - create a synthetic recording in the LabChart MAT format
%
% All signals are computed here. Nothing comes from a participant.
% The random numbers are generated below, so every run gives the same data.

function make_demo_data

samplerate = 2000;           % Hz
record_length = 2000;        % samples, i.e. 1 s per trial
trials_per_block = 10;
titles = char('FDI_left','FDI_right','Trigger');
comtext = char('100% 45','110% 50');       % % motor threshold, machine setting
mep_size = [0.3 0.8];        % mV, mean MEP size of each block
mep_latency = 22;            % ms after stimulation
mep_duration = 50;           % ms
no_mep_trials = [3 7];       % trials without a response
noisy_trial = 15;            % trial with muscle activity before stimulation

params = globalparameters;   % for the trigger position and the EMG delay

numchannels = size(titles,1);
numblocks = numel(mep_size);
numtrials = numblocks * trials_per_block;
time = (1:record_length) / samplerate * 1000 - params.trig_pos - params.delsys_delay;
trigger_time = (1:record_length) / samplerate * 1000 - params.trig_pos;

noise = 0.003 * pseudo_normal(numchannels * numtrials * record_length);
trial_factor = 1 + 0.25 * pseudo_normal(numtrials + 1);

data = zeros(1, numchannels * numtrials * record_length);
datastart = zeros(numchannels, numtrials);
dataend = zeros(numchannels, numtrials);
position = 0;

for trial = 1:numtrials
    block = ceil(trial / trials_per_block);
    for channel = 1:numchannels
        range = position + (1:record_length);
        signal = noise(range);
        if channel == 1 && ~any(trial == no_mep_trials)
            t = time - mep_latency;
            inside = t >= 0 & t <= mep_duration;
            shape = sin(2*pi*t/mep_duration) .* sin(pi*t/mep_duration);
            signal(inside) = signal(inside) + ...
                0.65 * mep_size(block) * trial_factor(trial) * shape(inside);
        end
        if channel == 1 && trial == noisy_trial
            before = time > -100 & time < 0;
            signal(before) = 10 * signal(before);
        end
        if channel == 3
            signal(trigger_time >= 0 & trigger_time < 1) = 3;
        end
        data(range) = signal;
        datastart(channel,trial) = position + 1;
        dataend(channel,trial) = position + record_length;
        position = position + record_length;
    end
end

% The remaining fields follow the LabChart export. The times are placeholders.
recording.data = data;
recording.datastart = datastart;
recording.dataend = dataend;
recording.titles = titles;
recording.rangemin = -10 * ones(numchannels,numtrials);
recording.rangemax = 10 * ones(numchannels,numtrials);
recording.unittext = 'mV';
recording.unittextmap = ones(numchannels,numtrials);
recording.blocktimes = zeros(1,numtrials);
recording.tickrate = samplerate * ones(1,numtrials);
recording.samplerate = samplerate * ones(numchannels,numtrials);
recording.firstsampleoffset = zeros(numchannels,numtrials);
% channel (-1 = all), first trial of the block, position, type, comment number
recording.com = [-1 1 1 1 1; -1 trials_per_block+1 1 1 2];
recording.comtext = comtext;

folder = fullfile(fileparts(mfilename('fullpath')), 'results', 'demo01');
if ~exist(folder,'dir')
    mkdir(folder);
end
save(fullfile(folder,'demo01_left_hand.mat'), '-struct', 'recording', '-v6');

end


function z = pseudo_normal(n)
% Normally distributed numbers from a simple generator with a fixed start
u = zeros(1, 2*ceil(n/2));
state = 20261227;
for k = 1:numel(u)
    state = mod(16807 * state, 2147483647);
    u(k) = state / 2147483647;
end
half = numel(u) / 2;
r = sqrt(-2 * log(u(1:half)));
angle = 2 * pi * u(half+1:end);
z = [r .* cos(angle), r .* sin(angle)];
z = z(1:n);
end
