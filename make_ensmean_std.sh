#!/bin/bash
# ==============================================================
# WisoMIP Core Representative Script
# Ensemble mean and standard deviation (ENS) calculation
# ==============================================================

# --------- 1) Environment setup ---------
module load cdo
module load nco

# Directory and output prefix
WORKDIR="/path/to/WisoMIP/data"
OUTDIR="${WORKDIR}/ENSEMBLE"
mkdir -p "${OUTDIR}"

# List of models included in the ensemble
MODELS=("CAM5" "CAM6" "ECHAM" "GISS" "GSM" "LMDZ" "MIROC" "NICAM")

# --------- 2) Ensemble mean & stddev calculation ---------

# Merge all model files into one multi-input command
model_files=()
for m in "${MODELS[@]}"; do
  model_files+=("${WORKDIR}/Total.${m}_Monthly.nc")
done

# Ensemble mean
cdo ensmean "${model_files[@]}" "${OUTDIR}/Total.ENSEMBLE_Monthly.nc"

# Ensemble stddev
cdo ensstd  "${model_files[@]}" "${OUTDIR}/Total.ENSEMBLE.STD_Monthly.nc"
