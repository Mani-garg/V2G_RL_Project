function generate_price_traces()
% generate_price_traces - create synthetic price series for training/testing
% Saves price traces as variable priceSet in data/price_traces.mat

rng(42); % reproducible

dt = 15*60; % seconds
stepsPerDay = 24*3600 / dt;
t = (0:stepsPerDay-1) * dt / 3600; % hours

% base sinusoidal daily price (USD/kWh)
basePrice = 0.08 + 0.04 * (sin(2*pi*(t-5)/24) + 1)/2; % low at night, high day

% create variants: spikes, flat, high-peak, inverted (for robustness)
numVariants = 10;
priceSet = zeros(stepsPerDay, numVariants);
for i = 1:numVariants
    spikeTimes = randperm(stepsPerDay, randi([1,3])); % 1-3 spikes
    spikeMag = 0.10 + 0.30*rand();
    p = basePrice + 0.01*randn(1,stepsPerDay); % small noise
    for s = spikeTimes
        width = randi([1,4]);
        idx = max(1, s-floor(width/2)):min(stepsPerDay, s+floor(width/2));
        p(idx) = p(idx) + spikeMag * exp(-((0:numel(idx)-1)/(numel(idx))).^2);
    end
    if rand() < 0.2
        % inverted pattern occasionally
        p = max(0.01, 0.12 - (p-0.01));
    end
    % scale and clip
    p = max(0.01, p);
    priceSet(:,i) = p';
end

% Also create a multi-day concatenated version for longer training if needed
priceLong = repmat(mean(priceSet,2), 7, 1); % 7-day repetition

% save file
save(fullfile('..','data','price_traces.mat'),'priceSet','priceLong','dt');

fprintf('Saved data/price_traces.mat with %d variants (dt=%d sec).\n', numVariants, dt);
end
