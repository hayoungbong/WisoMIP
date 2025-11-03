;===============================================================
; WisoMIP Core Representative Script
; Compute Mann–Kendall trend for multiple variables
;===============================================================

load "$NCARG_ROOT/lib/ncarg/nclscripts/csm/contributed.ncl"
load "$NCARG_ROOT/lib/ncarg/nclscripts/csm/shea_util.ncl"

begin
  ;─────────────────────────────────────────────
  ; 1. Basic settings
  ;─────────────────────────────────────────────
  yrStrt = 1979
  yrLast = 2021
  dir = "/..."

  f = addfile(dir + "/Total.ENSEMBLE_Yearly.nc", "r")
  lat  = f->lat
  lon  = f->lon
  nlat = dimsizes(lat)
  nlon = dimsizes(lon)

  ;─────────────────────────────────────────────
  ; 2. Read variables
  ;─────────────────────────────────────────────
  ts       = f->ts
  pr       = f->pr
  sh       = f->sh
  qvsum    = f->qvsum
  iuq      = f->iuq
  ivq      = f->ivq
  d18Op    = f->d18Op
  dexcessp = f->dexcessp
  d18Os    = f->d18Os
  dexcesss = f->dexcesss
  d18Ow    = f->d18Ow
  dexcessw = f->dexcessw

  iwindq   = wind_speed(iuq, ivq)

  ;─────────────────────────────────────────────
  ; 3. Mann–Kendall trend test
  ;─────────────────────────────────────────────
  opt = False
  t_ts       = trend_manken(ts,       opt, 0)
  t_pr       = trend_manken(pr,       opt, 0)
  t_sh       = trend_manken(sh,       opt, 0)
  t_qvsum    = trend_manken(qvsum,    opt, 0)
  t_iuq      = trend_manken(iuq,      opt, 0)
  t_ivq      = trend_manken(ivq,      opt, 0)
  t_d18Op    = trend_manken(d18Op,    opt, 0)
  t_dexcessp = trend_manken(dexcessp, opt, 0)
  t_d18Os    = trend_manken(d18Os,    opt, 0)
  t_dexcesss = trend_manken(dexcesss, opt, 0)
  t_d18Ow    = trend_manken(d18Ow,    opt, 0)
  t_dexcessw = trend_manken(dexcessw, opt, 0)
  t_iwindq   = trend_manken(iwindq,   opt, 0)

  ;─────────────────────────────────────────────
  ; 4. Extract slope and significance
  ;─────────────────────────────────────────────
  slope_ts       = t_ts(1,:,:)
  slope_pr       = t_pr(1,:,:)
  slope_sh       = t_sh(1,:,:) * 1000.
  slope_qvsum    = t_qvsum(1,:,:)
  slope_iuq      = t_iuq(1,:,:)
  slope_ivq      = t_ivq(1,:,:)
  slope_d18Op    = t_d18Op(1,:,:)
  slope_dexcessp = t_dexcessp(1,:,:)
  slope_d18Os    = t_d18Os(1,:,:)
  slope_dexcesss = t_dexcesss(1,:,:)
  slope_d18Ow    = t_d18Ow(1,:,:)
  slope_dexcessw = t_dexcessw(1,:,:)
  slope_iwindq   = t_iwindq(1,:,:)

  sig_ts       = t_ts(0,:,:)
  sig_pr       = t_pr(0,:,:)
  sig_sh       = t_sh(0,:,:)
  sig_qvsum    = t_qvsum(0,:,:)
  sig_iuq      = t_iuq(0,:,:)
  sig_ivq      = t_ivq(0,:,:)
  sig_d18Op    = t_d18Op(0,:,:)
  sig_dexcessp = t_dexcessp(0,:,:)
  sig_d18Os    = t_d18Os(0,:,:)
  sig_dexcesss = t_dexcesss(0,:,:)
  sig_d18Ow    = t_d18Ow(0,:,:)
  sig_dexcessw = t_dexcessw(0,:,:)
  sig_iwindq   = t_iwindq(0,:,:)

  ;─────────────────────────────────────────────
  ; 5. Save to NetCDF
  ;─────────────────────────────────────────────
  fout = addfile("trend_SWING_core.nc", "c")

  fout->trend_ts       = slope_ts
  fout->trend_pr       = slope_pr
  fout->trend_sh       = slope_sh
  fout->trend_qvsum    = slope_qvsum
  fout->trend_iuq      = slope_iuq
  fout->trend_ivq      = slope_ivq
  fout->trend_d18Op    = slope_d18Op
  fout->trend_dexcessp = slope_dexcessp
  fout->trend_d18Os    = slope_d18Os
  fout->trend_dexcesss = slope_dexcesss
  fout->trend_d18Ow    = slope_d18Ow
  fout->trend_dexcessw = slope_dexcessw
  fout->trend_iwindq   = slope_iwindq

  fout->sig_ts       = sig_ts
  fout->sig_pr       = sig_pr
  fout->sig_sh       = sig_sh
  fout->sig_qvsum    = sig_qvsum
  fout->sig_iuq      = sig_iuq
  fout->sig_ivq      = sig_ivq
  fout->sig_d18Op    = sig_d18Op
  fout->sig_dexcessp = sig_dexcessp
  fout->sig_d18Os    = sig_d18Os
  fout->sig_dexcesss = sig_dexcesss
  fout->sig_d18Ow    = sig_d18Ow
  fout->sig_dexcessw = sig_dexcessw
  fout->sig_iwindq   = sig_iwindq

  print("Trend calculation complete. Saved to trend_SWING_core.nc")

end
