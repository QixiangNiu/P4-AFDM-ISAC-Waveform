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

function [y,details] = jakes_channel(x,cfg)
%JAKES_CHANNEL Paper Eqs. (6)-(8), with selectable omega_d interpretation.
x = x(:);
t = (0:numel(x)-1).'/cfg.fs;
M0 = cfg.jakesM0;

switch lower(string(cfg.jakesFormulaMode))
    case "paper"
        % The paper states omega_d=2*pi*fc.
        omegaD = 2*pi*cfg.fc;
    case "physical"
        % Conventional maximum Doppler angular frequency.
        maximumDoppler = abs(cfg.channelVelocity)*cfg.fc/cfg.soundSpeed;
        omegaD = 2*pi*maximumDoppler;
    otherwise
        error('Unknown Jakes formula mode: %s',cfg.jakesFormulaMode);
end

phiM = cfg.jakesInitialPhase;
hr = sqrt(2)*cos(phiM)*cos(omegaD*t);
hq = sqrt(2)*sin(phiM)*cos(omegaD*t);
for m = 1:M0
    phiMComponent = m*pi/(M0+1);
    omegaM = omegaD*cos(2*pi*m/cfg.jakesM);
    hr = hr+2*cos(phiMComponent)*cos(omegaM*t);
    hq = hq+2*sin(phiMComponent)*cos(omegaM*t);
end

H = hr+1j*hq;
y = H.*x;
details.model = "jakes";
details.formulaMode = cfg.jakesFormulaMode;
details.transferFunction = H;
details.omegaD = omegaD;
end
