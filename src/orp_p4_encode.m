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

function xPrime = orp_p4_encode(x,theta)
%ORP_P4_ENCODE Paper Eq. (11): x'[n]=x[n]exp(j(phi[n]+theta[n])).
x = x(:);
theta = theta(:);
if numel(theta) ~= numel(x)
    error('x and theta must have the same length.');
end
n = (0:numel(x)-1).';
phi = pi*n.^2/numel(x)-pi*n;
xPrime = x.*exp(1j*(phi+theta));
end
