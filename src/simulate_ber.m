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

function out = simulate_ber(thetaSequences,cfg)
%SIMULATE_BER Uncoded Gray 16-QAM BER under the paper's receiver statement.
if size(thetaSequences,1) ~= cfg.N || ...
        size(thetaSequences,2) ~= numel(cfg.thetaGrid)
    error('thetaSequences must be N-by-numel(thetaGrid).');
end

commonState = rng;
rng(commonState);
out.qam16 = ber_curve(zeros(cfg.N,1),false,cfg);
rng(commonState);
out.p4 = ber_curve(zeros(cfg.N,1),true,cfg);
out.orp = zeros(numel(cfg.thetaGrid),numel(cfg.berSnrDb));
for it = 1:numel(cfg.thetaGrid)
    rng(commonState);
    out.orp(it,:) = ber_curve(thetaSequences(:,it),true,cfg);
end
out.thetaGrid = cfg.thetaGrid;
out.snrDb = cfg.berSnrDb;
out.receiverKnowsPerturbation = cfg.receiverKnowsPerturbation;
end

function ber = ber_curve(theta,useP4,cfg)
nBlocks = ceil(cfg.berSymbolsPerSnr/cfg.N);
nSymbols = nBlocks*cfg.N;
bits = randi([0 1],4*nSymbols,1);
symbols = qam16_mod(bits);
p4 = p4_code(cfg.N);
ber = zeros(size(cfg.berSnrDb));

for is = 1:numel(cfg.berSnrDb)
    bitErrors = 0;
    symbolOffset = 0;
    noiseVariance = 10^(-cfg.berSnrDb(is)/10);
    for ib = 1:nBlocks
        indices = symbolOffset+(1:cfg.N);
        x = symbols(indices);
        if useP4
            transmitted = orp_p4_encode(x,theta);
        else
            transmitted = x;
        end
        s = afdm_idaft(transmitted,cfg.c1,cfg.c2);
        noise = sqrt(noiseVariance/2)* ...
            (randn(cfg.N,1)+1j*randn(cfg.N,1));
        recovered = afdm_daft(s+noise,cfg.c1,cfg.c2);
        if useP4
            recovered = recovered.*conj(p4);
            if cfg.receiverKnowsPerturbation
                recovered = recovered.*exp(-1j*theta);
            end
        end
        estimatedBits = qam16_demod(recovered);
        trueBits = bits(4*symbolOffset+(1:4*cfg.N));
        bitErrors = bitErrors+sum(estimatedBits ~= trueBits);
        symbolOffset = symbolOffset+cfg.N;
    end
    ber(is) = bitErrors/(4*nSymbols);
end
end
