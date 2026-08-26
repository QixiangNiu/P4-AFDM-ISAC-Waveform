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

function [thetaBest,history] = optimize_orp_p4(dataSymbols,thetaMax,cfg)
%OPTIMIZE_ORP_P4 Paper Algorithm 1 applied to optimization problem (12).
Np = cfg.psoParticles;
T = cfg.psoIterations;
N = cfg.N;
if thetaMax < 0
    error('thetaMax must be nonnegative.');
end
if thetaMax == 0
    thetaBest = zeros(N,1);
    history = waf_psl_objective(thetaBest,dataSymbols,cfg);
    return
end

position = -thetaMax+2*thetaMax*rand(N,Np);
velocityLimit = cfg.velocityLimitFraction*(2*thetaMax);
velocity = -velocityLimit+2*velocityLimit*rand(N,Np);
fitness = zeros(1,Np);
for ip = 1:Np
    fitness(ip) = waf_psl_objective(position(:,ip),dataSymbols,cfg);
end

personalBest = position;
personalFitness = fitness;
[globalFitness,index] = min(personalFitness);
globalBest = personalBest(:,index);
history = nan(T,1);
staleIterations = 0;

for iteration = 1:T
    previousFitness = globalFitness;
    omega = cfg.inertiaMax-(cfg.inertiaMax-cfg.inertiaMin)* ...
        (iteration-1)/max(T-1,1);
    r1 = rand(N,Np);
    r2 = rand(N,Np);
    velocity = omega*velocity+cfg.eta1*r1.*(personalBest-position)+ ...
        cfg.eta2*r2.*(globalBest-position);
    velocity = min(max(velocity,-velocityLimit),velocityLimit);
    position = min(max(position+velocity,-thetaMax),thetaMax);

    for ip = 1:Np
        fitness(ip) = waf_psl_objective(position(:,ip),dataSymbols,cfg);
        if fitness(ip) < personalFitness(ip)
            personalBest(:,ip) = position(:,ip);
            personalFitness(ip) = fitness(ip);
        end
    end

    [candidateFitness,index] = min(personalFitness);
    if candidateFitness < globalFitness
        globalFitness = candidateFitness;
        globalBest = personalBest(:,index);
    end
    history(iteration) = globalFitness;

    if abs(previousFitness-globalFitness) < cfg.convergenceTolerance
        staleIterations = staleIterations+1;
    else
        staleIterations = 0;
    end
    if staleIterations >= cfg.convergencePatience
        history = history(1:iteration);
        break
    end
end
thetaBest = globalBest;
end
