;===============================================================
; WisoMIP Core Representative Script
; Correlation and Standard Deviation Ratio with Reanalysis (GNIP)
;===============================================================

load "$NCARG_ROOT/lib/ncarg/nclscripts/csm/gsn_code.ncl"
load "$NCARG_ROOT/lib/ncarg/nclscripts/csm/contributed.ncl"

begin
  ;─────────────────────────────────────────────────────────────
  ; 1. File path and variable setup (user edit section)
  ;─────────────────────────────────────────────────────────────
  f_model  = addfile("Total.ENSEMBLE_Monthly.nc","r")
  f_gnip   = addfile("GNIP_t42grid.nc","r")
  f_rean   = addfile("ERA5_t42grid.nc","r")

  varname  = "d18Op"   ; example variable (can change to pr, temp, dexcess, etc.)
  yrStrt   = 1979
  yrLast   = 2020
  ntime    = (yrLast - yrStrt + 1) * 12

  ;─────────────────────────────────────────────────────────────
  ; 2. Read data & compute monthly anomalies
  ;─────────────────────────────────────────────────────────────
  x_model = f_model->$varname$(0:ntime-1,:,:)
  x_gnip  = f_gnip->$varname$(0:ntime-1,:,:)
  x_rean  = f_rean->$varname$(0:ntime-1,:,:)

  x_model_ano = calcMonAnomTLL(x_model, clmMonTLL(x_model))
  x_gnip_ano  = calcMonAnomTLL(x_gnip,  clmMonTLL(x_gnip))
  x_rean_ano  = calcMonAnomTLL(x_rean,  clmMonTLL(x_rean))

  ;─────────────────────────────────────────────────────────────
  ; 3. Compute correlation and standard deviation ratio
  ;─────────────────────────────────────────────────────────────
  cor_map    = escorc(x_model_ano, x_gnip_ano)     ; model vs GNIP
  stddev_map = stddev(x_model_ano) / stddev(x_gnip_ano)

  ;─────────────────────────────────────────────────────────────
  ; 4. Output summary
  ;─────────────────────────────────────────────────────────────
  print("Global correlation average: " + avg(cor_map))
  print("Global stddev ratio average: " + avg(stddev_map))

  ;─────────────────────────────────────────────────────────────
  ; Optional: Write to NetCDF for plotting
  ;─────────────────────────────────────────────────────────────
  ; fout = addfile("output_correlation_stddev.nc","c")
  ; fout->correlation = cor_map
  ; fout->std_ratio   = stddev_map

end

