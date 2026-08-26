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

function cfg = config_paper(mode)
%CONFIG_PAPER Parameters for the P4-AFDM paper reproduction.
if nargin < 1
    mode = "quick";
end

cfg.mode = lower(string(mode));
cfg.seed = 20250301;

% Parameters disclosed in Section IV of the paper.
cfg.N = 128;
cfg.c1 = 2;
cfg.c2 = 1;
cfg.symbolDuration = 10e-3;
cfg.bandwidth = 12.8e3;
cfg.fs = cfg.bandwidth;
cfg.fc = 5e3;
cfg.soundSpeed = 1500;
cfg.velocityRange = [-10 10];
cfg.thetaMax = pi/4;

% Detection-channel selection. Keep one line active and the other commented.
cfg.channelModel = "simple";
% cfg.channelModel = "jakes";

% Simple reproducible multipath model (parameters not disclosed by the paper).
cfg.simplePathDelays = [0 4];
cfg.simplePathGainsDb = [0 -6];

% Jakes model from paper Eqs. (6)-(8).
cfg.jakesM0 = 32;
cfg.jakesM = 4*cfg.jakesM0+2; % M is not defined in the paper.
cfg.jakesInitialPhase = pi/4;
cfg.jakesFormulaMode = "paper";
% cfg.jakesFormulaMode = "physical";
cfg.channelVelocity = 5;

% PSO parameters disclosed in Algorithm 1 and Section IV.
cfg.psoParticles = 50;
cfg.psoIterations = 100;
cfg.eta1 = 2.0;
cfg.eta2 = 2.0;
cfg.inertiaMax = 0.9;
cfg.inertiaMin = 0.4;
cfg.velocityLimitFraction = 0.20;
cfg.convergenceTolerance = 1e-7;
cfg.convergencePatience = 10;

% Finite WAF region used to evaluate paper Eq. (13).
cfg.wafVelocities = linspace(-5,5,81);
cfg.wafDelays = -48:48;
cfg.psoVelocities = linspace(-5,5,9);
cfg.psoDelays = -12:12;

% Detection settings. PFA and SNR range follow the paper; target values and
% Monte Carlo counts are explicit reproduction assumptions.
cfg.pfa = 0.05;
cfg.detectionSnrDb = -10:1:10;
cfg.targetDelaySamples = 10;
cfg.targetVelocity = 5;
cfg.targetAmplitude = 1;

% BER settings. The paper states that theta is unknown to the receiver.
cfg.receiverKnowsPerturbation = false;
cfg.berSnrDb = 0:2:20;
cfg.thetaGrid = [0 pi/16 pi/8 3*pi/16 pi/4];

switch cfg.mode
    case {"quick","fast"}
        cfg.psoParticles = 8;
        cfg.psoIterations = 8;
        cfg.psoVelocities = [-5 0 5];
        cfg.psoDelays = -8:8;
        cfg.detectionTrials = 120;
        cfg.thresholdTrials = 250;
        cfg.berSymbolsPerSnr = 2e4;
    case "paper"
        cfg.detectionTrials = 1500;
        cfg.thresholdTrials = 4000;
        cfg.berSymbolsPerSnr = 2e5;
    otherwise
        error('Mode must be ''quick'', ''fast'', or ''paper''.');
end
end
