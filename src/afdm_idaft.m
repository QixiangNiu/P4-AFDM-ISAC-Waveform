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

function s = afdm_idaft(x,c1,c2)
%AFDM_IDAFT Direct implementation of paper Eq. (3).
x = x(:);
N = numel(x);
n = (0:N-1).';
k = (0:N-1).';
pre = exp(1j*2*pi*c2*n.^2) .* x;
s = exp(1j*2*pi*c1*k.^2) .* (sqrt(N)*ifft(pre));
end
