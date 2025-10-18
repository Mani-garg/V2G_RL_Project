% ============================================================
% startup_project.m — V2G_RL_Project initialization script
% ============================================================

% --- Locate project root ---
projectRoot = fileparts(mfilename('fullpath'));
if isempty(projectRoot)
    projectRoot = pwd; % fallback when run interactively
end

% If running inside /src, move one level up to main project folder
if endsWith(projectRoot, 'src')
    projectRoot = fileparts(projectRoot);
end
cd(projectRoot);

% --- Set up paths ---
addpath(fullfile(projectRoot, 'src'));
addpath(genpath(fullfile(projectRoot, 'src')));

% --- Ensure data folder exists ---
dataFolder = fullfile(projectRoot, 'data');
if ~exist(dataFolder, 'dir')
    mkdir(dataFolder);
    fprintf('Created missing data folder: %s\n', dataFolder);
end

% --- Load parameters ---
paramsFile = fullfile(projectRoot, 'src', 'params.m');
if isfile(paramsFile)
    run(paramsFile);  % loads 'params'
else
    warning('params.m not found in src folder!');
end

% --- Load or generate price traces ---
priceFile = fullfile(dataFolder, 'price_traces.mat');
if ~isfile(priceFile)
    fprintf('price_traces.mat not found — generating synthetic traces...\n');
    cd(fullfile(projectRoot, 'src'));
    generate_price_traces();
    cd(projectRoot);
end

% --- Load generated data ---
if isfile(priceFile)
    S = load(priceFile);
    priceSet = S.priceSet;
    priceLong = S.priceLong;
    clear S;
    fprintf('✅ Project ready. Params loaded and price traces available.\n');
else
    error('❌ price_traces.mat could not be created. Check generate_price_traces.m');
end
