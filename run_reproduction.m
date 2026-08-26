% =========================================================================
% *       *  *********  *       *
% **      *  *       *  *       *
% * *     *  *       *  *       *
% *  *    *  *       *  *       *
% *   *   *  *********  *       *
% *    *  *  *          *       *
% *     * *  *          *       *
% *      **  *          *       *
% *       *  *           *******
%
% Author: QIXIANG NIU
% Affiliation:
%   Northwestern Polytechnical University, School of Marine Science and Technology
%   Underwater Communication and Cooperative Detection Laboratory
%   Ocean Institute, Northwestern Polytechnical University
% Chinese affiliation:
%   西北工业大学航海学院“水下通信与协同探测”实验室
%   西北工业大学海洋研究院
% Date: 2023-10-15
% Copyright (c) 2023 QIXIANG NIU. All rights reserved.
% For academic research and reproducibility. Retain this notice.
% =========================================================================

function results = run_reproduction(mode)
%RUN_REPRODUCTION Execute the numerical reproduction without graphics/files.
if nargin < 1
    mode = "quick";
end

rootDir = fileparts(mfilename('fullpath'));
addpath(fullfile(rootDir,'src'));
cfg = config_paper(mode);
rng(cfg.seed,'twister');

bits = randi([0 1],4*cfg.N,1);
dataSymbols = qam16_mod(bits);

thetaSequences = zeros(cfg.N,numel(cfg.thetaGrid));
psoHistory = cell(1,numel(cfg.thetaGrid));
for it = 1:numel(cfg.thetaGrid)
    thetaMax = cfg.thetaGrid(it);
    if thetaMax == 0
        thetaSequences(:,it) = zeros(cfg.N,1);
        psoHistory{it} = waf_psl_objective(zeros(cfg.N,1),dataSymbols,cfg);
    else
        [thetaSequences(:,it),psoHistory{it}] = ...
            optimize_orp_p4(dataSymbols,thetaMax,cfg);
    end
end

[~,idxPi8] = min(abs(cfg.thetaGrid-pi/8));
[~,idxPi4] = min(abs(cfg.thetaGrid-pi/4));
sQam = afdm_idaft(dataSymbols,cfg.c1,cfg.c2);
sP4 = afdm_idaft(orp_p4_encode(dataSymbols,zeros(cfg.N,1)),cfg.c1,cfg.c2);
sPi8 = afdm_idaft(orp_p4_encode(dataSymbols,thetaSequences(:,idxPi8)),cfg.c1,cfg.c2);
sPi4 = afdm_idaft(orp_p4_encode(dataSymbols,thetaSequences(:,idxPi4)),cfg.c1,cfg.c2);

[wafP4,delaySeconds,velocities] = wideband_ambiguity( ...
    sP4,cfg.wafDelays,cfg.wafVelocities,cfg);
[wafOrp,~,~] = wideband_ambiguity( ...
    sPi4,cfg.wafDelays,cfg.wafVelocities,cfg);
[autocorrelationP4,lags] = normalized_autocorrelation(sP4);
[autocorrelationOrp,~] = normalized_autocorrelation(sPi4);

waveforms = struct('qam16',sQam,'p4',sP4,'orpPi8',sPi8,'orpPi4',sPi4);
detection = simulate_detection(waveforms,cfg);
ber = simulate_ber(thetaSequences,cfg);

results = struct;
results.config = cfg;
results.dataBits = bits;
results.dataSymbols = dataSymbols;
results.thetaSequences = thetaSequences;
results.psoHistory = psoHistory;
results.waveforms = waveforms;
results.wafP4 = wafP4;
results.wafOrp = wafOrp;
results.wafDelaySeconds = delaySeconds;
results.wafVelocities = velocities;
results.autocorrelationP4 = autocorrelationP4;
results.autocorrelationOrp = autocorrelationOrp;
results.autocorrelationLags = lags;
results.detection = detection;
results.ber = ber;

if nargout == 0
    assignin('base','P4_AFDM_ISAC_results',results);
end
end
