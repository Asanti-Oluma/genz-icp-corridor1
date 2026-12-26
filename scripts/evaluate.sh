#!/usr/bin/env bash
# Usage (from the repository root): ./scripts/evaluate.sh trajectories/threshold_0.2.tum
# For headless plotting first run: evo_config set plot_backend Agg
GT=trajectories/ground_truth_repaired.tum
evo_ape tum $GT "$1" -a -r trans_part
evo_rpe tum $GT "$1" -a -r trans_part
