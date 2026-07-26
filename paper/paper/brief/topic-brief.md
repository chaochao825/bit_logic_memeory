# Topic Brief

## Topic
Characterizing which forms of redundancy survive in fixed ternary BitNet
layers: task-aware codebooks and residuals under complete-stream accounting,
plus exact hardwired reuse under standard-cell synthesis.

## Scope
The work targets pretrained ternary linear layers whose weights are fixed at
deployment. It studies direct hardwiring, task-aware vector quantization,
codebook plus sparse residual, weighted low-rank correction, and exact COPY/NEG
or Signed-CSE reuse. Evidence covers layer-0 q/k/v/o/up/down projections,
bit-exact codec round trips, disjoint calibration/selection/final-test layer-output
distortion, Chisel-generated RTL, three-way simulation, Yosys checks, and
pre-layout Design Compiler mapping of selected 16x128 crops. Full-model
retraining, end-task perplexity, physical layout, signoff timing, and
manufactured-silicon PPA claims are out of scope.

## Audience
Hardware-ML, model-compression, and design-automation researchers working on
fixed-weight accelerators and low-bit large language models.

## Constraints
- Venue: DATE-style IEEE conference paper, with an arXiv preprint fallback.
- Page target: 8 pages of main text plus references and supplementary artifacts.
- Deadline: no fixed external deadline.
- Special requirements: every quantitative claim must link to a versioned result;
  final-test activations must never influence fitting or route selection; mapped
  area/delay claims require the recorded EDA flow; structural proxies must be
  labeled; direct fixed-weight logic is prior art and is not claimed as novel;
  no "first" claim without an exhaustive prior-art check.

## Key Terms
BitNet, ternary neural network, vector quantization, activation-aware
quantization, sparse residual, fixed-model hardwiring, logic synthesis,
hardware-aware compression, signed common-subexpression elimination.
