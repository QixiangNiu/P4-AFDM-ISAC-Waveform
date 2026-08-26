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

function [y,details] = apply_channel_model(x,cfg)
%APPLY_CHANNEL_MODEL Select the requested detection-channel implementation.
switch lower(string(cfg.channelModel))
    case "simple"
        [y,details] = simple_multipath_channel(x,cfg);
    case "jakes"
        [y,details] = jakes_channel(x,cfg);
    otherwise
        error('Unknown channel model: %s',cfg.channelModel);
end
end
