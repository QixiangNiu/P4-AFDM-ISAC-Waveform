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

function score = waf_psl_objective(theta,dataSymbols,cfg)
%WAF_PSL_OBJECTIVE Paper Eqs. (12)-(14) on a finite delay-Doppler grid.
xPrime = orp_p4_encode(dataSymbols,theta);
s = afdm_idaft(xPrime,cfg.c1,cfg.c2);
[psi,~,~] = wideband_ambiguity(s,cfg.psoDelays,cfg.psoVelocities,cfg);

[delayGrid,velocityGrid] = ndgrid(cfg.psoDelays,cfg.psoVelocities);
alphaGrid = (cfg.soundSpeed-velocityGrid)./(cfg.soundSpeed+velocityGrid);
betaGrid = cfg.N*(alphaGrid-1);
weight = 1./(1+delayGrid.^2+betaGrid.^2);

% Equation (13) explicitly restricts the maximum to m~=0 and beta~=0.
valid = (delayGrid ~= 0) & (abs(betaGrid) > 10*eps);
if ~any(valid(:))
    error('The configured WAF grid has no valid sidelobe samples.');
end
weightedWaf = weight.*abs(psi);
score = max(weightedWaf(valid));
end
