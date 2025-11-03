Water Isotope Model Intercomparison Project (WisoMIP)

WisoMIP provides a coordinated multi-model framework to evaluate the isotopic and hydrological characteristics of present-day climate under consistent reanalysis forcing (ERA5).
This repository contains core representative analysis scripts and plotting examples used to generate diagnostic figures for the WisoMIP manuscript and dataset.

Reference:
Bong et al. (2025). “Water Isotope Model Intercomparison Project (WisoMIP): Present-day Climate.”
Journal of Geophysical Research: Atmospheres (submitted).
Preprint: https://doi.org/10.22541/essoar.175330911.17791287/v1
Data portal: NASA GISS WisoMIP Archive

Repository Overview
These scripts illustrate the main processing and regression steps used in the WisoMIP analysis and figure generation.
File	Description
make_ensmean_std.sh	Generates ensemble mean and standard deviation (ensmean, ensstd) fields from Total.{model_name}_Monthly.nc using CDO. (Figures 1–3)
calc_taylor_statistics.ncl	Computes correlation, normalized standard deviation, and RMSE values for the Taylor diagram comparison between models and satellite data. (Figure 4)
calc_correlation_std.ncl	Calculates Pearson’s correlation and normalized standard deviation for model–observation comparison and ensemble evaluation. (Figure 5)
extract_domeC.py	Extracts regional isotope values over Dome C from Total.{model_name}_Monthly.nc. (Figure 6)
trend_MannKendall_TheilSen.ncl	Performs Mann–Kendall non-parametric trend tests and Theil–Sen robust trend estimation on Total.{model_name}_Yearly.nc. (Figure 8)
regression_climate_index.ncl	Calculates regression coefficients and significance levels between normalized climate indices (e.g., ENSO, SAM, PDO, NAO) and isotope/hydrological variables. (Figure 9)
