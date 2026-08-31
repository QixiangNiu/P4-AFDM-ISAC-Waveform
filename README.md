# P4-AFDM Integrated Underwater Sensing and Communication Waveform

**Underwater Detection and Communication Integrated Waveform Design Based on P4 Encoding**

---

## 📑 Paper

**Underwater Detection and Communication Integrated Waveform Design Based on P4 Encoding**

Qixiang Niu, David Ramírez, Wentao Shi, and Qunfei Zhang<br>
*2025 IEEE Global Communications Conference (GLOBECOM)*, pp. 2607–2612, 2025.<br>
DOI: [10.1109/GLOBECOM59602.2025.11431764](https://doi.org/10.1109/GLOBECOM59602.2025.11431764)

---

## ✨ Highlights

- 🔹 Implements the P4 phase sequence in equations (9)–(10).
- 🔹 Implements the AFDM IDAFT/DAFT signal model corresponding to equation (3).
- 🔹 Implements the discrete wideband ambiguity function in equations (1)–(2).
- 🔹 Implements the weighted WAF sidelobe objective in equations (12)–(14).
- 🔹 Implements the linearly weighted particle swarm optimizer in equations (18)–(19) and Algorithm 1.
- 🔹 Implements ORP-P4 encoding directly as equation (11), without applying the P4 phase twice.
- 🔹 Provides selectable simple-multipath and Jakes detection-channel models.
- 🔹 Evaluates peak-to-average correlation detection probability and uncoded Gray 16-QAM BER.
- 🔹 Provides quick verification and paper-scale numerical modes.
- 🔹 Performs numerical simulation only: no figures, images, MAT files, or result files are generated.

---

## 🔎 Overview

Affine Frequency Division Multiplexing (AFDM) is considered in the paper as a waveform for integrated underwater detection and communication. The transmitted communication symbols are first encoded with a P4 polyphase sequence. A particle swarm optimizer then searches for a bounded phase-perturbation vector that minimizes a weighted peak sidelobe measure of the discrete wideband ambiguity function.

This repository reconstructs that numerical processing chain: 16-QAM symbol generation, P4 and ORP-P4 encoding, AFDM modulation and demodulation, wideband ambiguity evaluation, PSO phase optimization, selectable underwater-channel processing, peak-to-average detection, and communication BER estimation.

Parameters explicitly stated in the paper are kept in `config_paper.m`. Parameters not disclosed by the paper are separated as reproduction assumptions. Independently generated values may therefore differ from the published figures, while the implementation is designed to follow the disclosed mathematical model and reproduce its principal algorithmic behavior.

---

## 🧮 Mathematical Mapping

| Paper content | MATLAB implementation |
| --- | --- |
| WAF, equations (1)–(2) | `src/wideband_ambiguity.m` |
| AFDM IDAFT, equation (3) | `src/afdm_idaft.m` |
| Matched DAFT receiver | `src/afdm_daft.m` |
| P4 phase and sequence, equations (9)–(10) | `src/p4_code.m` |
| ORP-P4 encoding, equation (11) | `src/orp_p4_encode.m` |
| Weighted PSL objective, equations (12)–(14) | `src/waf_psl_objective.m` |
| PSO updates, equations (18)–(19) and Algorithm 1 | `src/optimize_orp_p4.m` |
| Jakes channel, equations (6)–(8) | `src/jakes_channel.m` |
| Peak-to-average detector below Fig. 6 | `src/simulate_detection.m` |
| BER experiments associated with Figs. 7–8 | `src/simulate_ber.m` |

---

## 🗂️ Repository Structure

```text
P4-AFDM-ISAC-Waveform/
├── README.md
├── config_paper.m
├── run_reproduction.m
├── self_test.m
└── src/
    ├── afdm_daft.m
    ├── afdm_idaft.m
    ├── apply_channel_model.m
    ├── jakes_channel.m
    ├── normalized_autocorrelation.m
    ├── optimize_orp_p4.m
    ├── orp_p4_encode.m
    ├── p4_code.m
    ├── qam16_demod.m
    ├── qam16_mod.m
    ├── simple_multipath_channel.m
    ├── simulate_ber.m
    ├── simulate_detection.m
    ├── waf_psl_objective.m
    └── wideband_ambiguity.m
```

### File descriptions

| File | Purpose |
| --- | --- |
| `run_reproduction.m` | Main entry point. Runs the complete numerical reproduction and returns a result structure. |
| `config_paper.m` | Central configuration for disclosed parameters, reproduction assumptions, channel selection, random seed, and run mode. |
| `self_test.m` | Checks QAM mapping, DAFT/IDAFT reconstruction, P4 encoding, WAF normalization, the WAF objective, and both channel models. |
| `src/orp_p4_encode.m` | Implements the communication-symbol, P4-phase, and optimized-perturbation relationship in equation (11). |
| `src/p4_code.m` | Generates the constant-modulus P4 sequence from equations (9)–(10). |
| `src/afdm_idaft.m` | Implements the IDAFT transmitter in equation (3). |
| `src/afdm_daft.m` | Implements the matched inverse transform used by the communication receiver. |
| `src/wideband_ambiguity.m` | Computes the interpolation-based discrete WAF over delay and radial-velocity grids. |
| `src/waf_psl_objective.m` | Computes the normalized and weighted WAF sidelobe maximum for `m ~= 0` and `beta ~= 0`. |
| `src/optimize_orp_p4.m` | Searches for the bounded perturbation vector using PSO and a linearly decreasing inertia weight. |
| `src/apply_channel_model.m` | Selects the configured simple or Jakes detection-channel implementation. |
| `src/simple_multipath_channel.m` | Implements a small reproducible multipath model for rapid method comparisons. |
| `src/jakes_channel.m` | Implements equations (6)–(8), with paper-literal and physical-Doppler interpretations. |
| `src/simulate_detection.m` | Estimates false-alarm thresholds and target-detection probabilities with the peak-to-average statistic. |
| `src/simulate_ber.m` | Estimates uncoded Gray 16-QAM BER for QAM, P4, and separately optimized ORP-P4 sequences. |
| `src/qam16_mod.m` | Toolbox-free unit-power Gray 16-QAM modulator. |
| `src/qam16_demod.m` | Toolbox-free hard-decision Gray 16-QAM demodulator. |
| `src/normalized_autocorrelation.m` | Computes the normalized aperiodic autocorrelation without toolbox dependencies. |

---

## 🛠️ Getting Started

### Requirements

- MATLAB R2021b or later is recommended.
- No external dataset is required.
- No third-party MATLAB toolbox is required by the current implementation.

### ▶️ Run Example

1. Open MATLAB and set the repository root as the current folder.
2. Run the numerical self-test:

```matlab
self_test
```

3. Run the quick reproduction:

```matlab
results = run_reproduction("quick");
```

4. Run the paper-scale PSO and Monte Carlo configuration when additional computation time is available:

```matlab
results = run_reproduction("paper");
```

If `run_reproduction` is called without an output argument, the result structure is placed in the MATLAB base workspace as:

```matlab
P4_AFDM_ISAC_results
```

The program does not create figures or write result files.

---

## 🌊 Channel Selection

The default detection channel is the small reproducible multipath model:

```matlab
cfg.channelModel = "simple";
% cfg.channelModel = "jakes";
```

To use the dedicated Jakes implementation, comment the first line and activate the second line in `config_paper.m`.

The Jakes function also supports two interpretations of the angular frequency:

```matlab
cfg.jakesFormulaMode = "paper";
% cfg.jakesFormulaMode = "physical";
```

- `"paper"` follows the printed relation `omega_d = 2*pi*fc`.
- `"physical"` uses the conventional maximum Doppler frequency `|v|*fc/c`.

The paper does not define `M` in `omega_m = omega_d*cos(2*pi*m/M)`. The configuration uses the conventional assumption `M = 4*M0 + 2`, with the disclosed value `M0 = 32`.

---

## 📈 Results Structure

The returned structure contains numerical data only:

| Field | Contents |
| --- | --- |
| `config` | Paper parameters, reproduction assumptions, run mode, and channel selection. |
| `dataBits` | Reproducible communication bits. |
| `dataSymbols` | Unit-power Gray 16-QAM symbols. |
| `thetaSequences` | Independently optimized phase-perturbation vectors for every configured `thetaMax`. |
| `psoHistory` | Best weighted-WAF objective value versus PSO iteration. |
| `waveforms` | QAM, P4, ORP-P4 `pi/8`, and ORP-P4 `pi/4` AFDM waveforms. |
| `wafP4`, `wafOrp` | Normalized discrete WAF arrays. |
| `wafDelaySeconds`, `wafVelocities` | WAF coordinate arrays. |
| `autocorrelationP4`, `autocorrelationOrp` | Normalized aperiodic autocorrelation results. |
| `detection` | Peak-to-average detection probabilities, thresholds, and selected channel model. |
| `ber` | BER arrays for QAM, P4, and every configured ORP-P4 perturbation limit. |

Expected qualitative behavior follows the paper: increasing the permitted optimized phase perturbation can reduce weighted WAF sidelobes and improve detection behavior, while an unknown perturbation at the receiver degrades communication BER.

---

## 🔖 Citation

If this reproduction or the original method contributes to your research, please cite the paper:

```bibtex
@inproceedings{niu2025p4afdm,
  author    = {Qixiang Niu and David Ram{\'i}rez and Wentao Shi and Qunfei Zhang},
  title     = {Underwater Detection and Communication Integrated Waveform Design Based on P4 Encoding},
  booktitle = {2025 IEEE Global Communications Conference (GLOBECOM)},
  year      = {2025},
  pages     = {2607--2612},
  doi       = {10.1109/GLOBECOM59602.2025.11431764}
}
```

---

## ✉️ Contact

QIXIANG NIU<br>
School of Marine Science and Technology, Northwestern Polytechnical University<br>
Underwater Communication and Cooperative Detection Laboratory<br>
Ocean Institute, Northwestern Polytechnical University<br>
Email: [niuqx@mail.nwpu.edu.cn](mailto:niuqx@mail.nwpu.edu.cn)

---

## 💡 Notes

- This repository is an independent MATLAB reproduction for academic research and method verification.
- Parameters disclosed in the paper are separated from additional assumptions in `config_paper.m`.
- The printed values `c1 = 2` and `c2 = 1` are retained. For integer sample indices, their quadratic phase factors are integer multiples of `2*pi`, making the implemented transform numerically equivalent to an IDFT for those values.
- The paper does not disclose the exact multipath taps, path powers, target distribution, Monte Carlo counts, WAF grid, interpolation boundary rule, or random seed.
- The paper states that optimized phase perturbations are unknown to the receiver. The default BER implementation follows that statement and may therefore show a high-SNR error floor.
- Set `cfg.receiverKnowsPerturbation = true` only for a separate perfect-knowledge sensitivity experiment.
- The `"quick"` mode validates the complete implementation but is not intended to provide statistically converged paper-level curves.
- The `"paper"` mode uses 50 PSO particles, up to 100 PSO iterations, 1500 target trials, and 4000 false-alarm threshold trials.
- No published paper figures, copyrighted graphical assets, or experimental datasets are included.

---

## 🛡️ License

Copyright © 2023 QIXIANG NIU.

Affiliations: 西北工业大学航海学院“水下通信与协同探测”实验室；西北工业大学海洋研究院。

The software in this repository is released under the [MIT License](LICENSE). Please retain the copyright and license notices in redistributed or modified copies. Academic users are also requested to cite the paper above when the implementation contributes to published work.
