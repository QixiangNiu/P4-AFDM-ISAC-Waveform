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

function [y,details] = simple_multipath_channel(x,cfg)
%SIMPLE_MULTIPATH_CHANNEL Reproducible assumed channel for quick comparisons.
x = x(:);
delays = cfg.simplePathDelays(:);
gains = 10.^(cfg.simplePathGainsDb(:)/20);
if numel(delays) ~= numel(gains)
    error('Simple-path delays and gains must have equal lengths.');
end
phases = zeros(size(gains));
if numel(phases) > 1
    phases(2:end) = 2*pi*rand(numel(phases)-1,1);
end
coefficients = gains.*exp(1j*phases);
y = zeros(size(x));
for ip = 1:numel(delays)
    delay = delays(ip);
    if delay < 0 || delay ~= floor(delay) || delay >= numel(x)
        error('Each simple-path delay must be an integer in [0,N-1].');
    end
    delayed = [zeros(delay,1);x(1:end-delay)];
    y = y+coefficients(ip)*delayed;
end
details.model = "simple";
details.delays = delays;
details.coefficients = coefficients;
end
