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

function symbols = qam16_mod(bits)
%QAM16_MOD Unit-power Gray 16-QAM, four input bits per symbol.
bits = bits(:);
if mod(numel(bits),4) ~= 0
    error('Bit count must be divisible by four.');
end
b = reshape(bits,4,[]).';
i = gray_pair_to_level(b(:,1),b(:,2));
q = gray_pair_to_level(b(:,3),b(:,4));
symbols = (i+1j*q)/sqrt(10);
end

function level = gray_pair_to_level(msb,lsb)
level = zeros(size(msb));
level(msb==0 & lsb==0) = -3;
level(msb==0 & lsb==1) = -1;
level(msb==1 & lsb==1) = 1;
level(msb==1 & lsb==0) = 3;
end
