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

function self_test()
%SELF_TEST Deterministic checks for formulas, dimensions, and both channels.
rootDir = fileparts(mfilename('fullpath'));
addpath(fullfile(rootDir,'src'));
cfg = config_paper("quick");
rng(42,'twister');

bits = randi([0 1],4*cfg.N,1);
x = qam16_mod(bits);
assert(isequal(bits,qam16_demod(x)),'16-QAM round trip failed.');

s = afdm_idaft(x,cfg.c1,cfg.c2);
xRecovered = afdm_daft(s,cfg.c1,cfg.c2);
assert(norm(x-xRecovered)/norm(x) < 1e-11,'DAFT round trip failed.');

p4 = p4_code(cfg.N);
encoded = orp_p4_encode(x,zeros(cfg.N,1));
assert(norm(encoded-x.*p4)/norm(encoded) < 1e-12,'P4 encoding failed.');

[waf,~,~] = wideband_ambiguity(s,-3:3,-1:1,cfg);
assert(abs(max(waf(:))-1) < 1e-12,'WAF normalization failed.');

score = waf_psl_objective(zeros(cfg.N,1),x,cfg);
assert(isfinite(score) && score >= 0,'WAF objective failed.');

cfg.channelModel = "simple";
[simpleOutput,simpleDetails] = apply_channel_model(s,cfg);
assert(isequal(size(simpleOutput),size(s)) && all(isfinite(simpleOutput)));
assert(simpleDetails.model == "simple");

cfg.channelModel = "jakes";
[jakesOutput,jakesDetails] = apply_channel_model(s,cfg);
assert(isequal(size(jakesOutput),size(s)) && all(isfinite(jakesOutput)));
assert(jakesDetails.model == "jakes");

fprintf('All P4-AFDM source-code tests passed.\n');
end
