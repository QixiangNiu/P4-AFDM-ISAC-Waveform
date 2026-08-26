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

function [waf,delaySeconds,velocities] = wideband_ambiguity(s,delays,velocities,cfg)
%WIDEBAND_AMBIGUITY Discrete WAF using delay and Doppler scaling.
s = s(:);
N = numel(s);
k = (0:N-1).';
waf = zeros(numel(delays),numel(velocities));
for iv = 1:numel(velocities)
    v = velocities(iv);
    alpha = (cfg.soundSpeed-v)/(cfg.soundSpeed+v);
    % Evaluate every delay in one interpolation call. Columns correspond
    % to delay hypotheses and rows to time samples.
    query = alpha*(k-delays(:).');
    scaled = interp1(k,s,query,'linear',0);
    correlation = sqrt(alpha)*sum(s.*conj(scaled),1);
    waf(:,iv) = abs(correlation(:)).^2;
end
waf = waf/max(waf(:)+eps);
delaySeconds = delays(:)/cfg.fs;
velocities = velocities(:).';
end
