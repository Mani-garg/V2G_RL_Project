% params.m - central parameters for V2G_RL_Project
params.dt = 15*60;                % time step in seconds (15 minutes)
params.stepsPerEpisode = (12*3600) / params.dt; % e.g., 12-hour night window
params.Ecap = 60;                 % battery capacity (kWh)
params.Pmax = 7;                  % kW max charge/discharge
params.eta_c = 0.95;              % charge efficiency
params.eta_d = 0.95;              % discharge efficiency
params.SOC_min = 0.10;            % min SOC
params.SOC_max = 0.95;            % max SOC
params.SOC_req = 0.80;            % owner required departure SOC
params.lambda_deg = 0.02;         % $/kWh degradation penalty (tune)
params.big_penalty = -100;        % terminal penalty if SOC < SOC_req
params.price_unit = 'USD_per_kWh';% just a label
params.randomSeed = 42;           % seed for reproducibility
