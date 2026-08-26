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

function bits = qam16_demod(symbols)
%QAM16_DEMOD Hard-decision inverse of QAM16_MOD.
z = symbols(:)*sqrt(10);
[bi1,bi2] = level_to_gray(real(z));
[bq1,bq2] = level_to_gray(imag(z));
bits = reshape([bi1 bi2 bq1 bq2].',[],1);
end

function [msb,lsb] = level_to_gray(value)
msb = value >= 0;
lsb = abs(value) < 2;
msb = double(msb); lsb = double(lsb);
end
