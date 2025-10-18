% ============================================================
% sanity_check.m — Basic validation script for V2G_RL_Project
% ============================================================

% --- Get project root safely ---
projectRoot = fileparts(mfilename('fullpath'));
if endsWith(projectRoot, 'src')
    projectRoot = fileparts(projectRoot);
end
cd(projectRoot);

% --- Add paths ---
addpath(fullfile(projectRoot, 'src'));
addpath(genpath(fullfile(projectRoot, 'src')));

% --- Load params file ---
paramsFile = fullfile(projectRoot, 'src', 'param.m');
if isfile(paramsFile)
    run(paramsFile);
    disp('✅ Params file loaded successfully.');
else
    error('❌ params.m not found inside src folder.');
end

% --- Load price traces ---
dataFile = fullfile(projectRoot, 'data', 'price_traces.mat');
if isfile(dataFile)
    load(dataFile, 'priceSet', 'priceLong', 'dt');
    fprintf('✅ Price trace file loaded successfully.\n');
else
    error('❌ price_traces.mat missing. Run startup_project.m first.');
end

% --- Display summary ---
fprintf('\nProject Sanity Check Summary:\n');
fprintf('Project Root: %s\n', projectRoot);
fprintf('Number of price traces: %d\n', numel(priceSet));
fprintf('Length of long trace: %d samples\n', numel(priceLong));
fprintf('Time step: %.4f hours\n', dt);
fprintf('\n✅ All core files and paths are valid.\n');
