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

function out = simulate_detection(waveforms,cfg)
%SIMULATE_DETECTION Peak-to-average detector described below paper Fig. 6.
names = fieldnames(waveforms);
commonState = rng;
for in = 1:numel(names)
    rng(commonState);
    name = names{in};
    reference = waveforms.(name)(:);
    reference = reference/(norm(reference)+eps);
    threshold = noise_threshold(reference,cfg);
    probability = zeros(size(cfg.detectionSnrDb));

    for is = 1:numel(cfg.detectionSnrDb)
        detections = 0;
        % Unit-energy reference is converted to the requested per-sample SNR.
        amplitude = cfg.targetAmplitude*sqrt(numel(reference))* ...
            10^(cfg.detectionSnrDb(is)/20);
        for trial = 1:cfg.detectionTrials
            echo = target_echo(reference,cfg);
            echo = apply_channel_model(echo,cfg);
            echo = echo/(norm(echo)+eps);
            noise = (randn(size(echo))+1j*randn(size(echo)))/sqrt(2);
            statistic = peak_mean_statistic(amplitude*echo+noise,reference);
            detections = detections+(statistic > threshold);
        end
        probability(is) = detections/cfg.detectionTrials;
    end
    out.(name) = probability;
    out.thresholds.(name) = threshold;
end
out.channelModel = cfg.channelModel;
end

function threshold = noise_threshold(reference,cfg)
statistics = zeros(cfg.thresholdTrials,1);
for trial = 1:cfg.thresholdTrials
    noise = (randn(size(reference))+1j*randn(size(reference)))/sqrt(2);
    statistics(trial) = peak_mean_statistic(noise,reference);
end
statistics = sort(statistics);
index = ceil((1-cfg.pfa)*numel(statistics));
index = max(1,min(numel(statistics),index));
threshold = statistics(index);
end

function echo = target_echo(s,cfg)
N = numel(s);
k = (0:N-1).';
alpha = (cfg.soundSpeed-cfg.targetVelocity)/ ...
    (cfg.soundSpeed+cfg.targetVelocity);
query = alpha*(k-cfg.targetDelaySamples);
echo = sqrt(alpha)*interp1(k,s,query,'linear',0);
end

function value = peak_mean_statistic(y,reference)
correlation = abs(conv(y,flipud(conj(reference))));
value = max(correlation)/(mean(correlation)+eps);
end
