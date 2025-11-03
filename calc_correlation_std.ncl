;===============================================================
; WisoMIP Core Representative Script
; Compute area-weighted mean vertical profile of δD (no plotting)
;===============================================================

load "$NCARG_ROOT/lib/ncarg/nclscripts/csm/contributed.ncl"

begin
  ;─────────────────────────────────────────────
  ; 1. Settings
  ;─────────────────────────────────────────────
  dir_path  = "/path/to/WisoMIP/files/"
  SAT       = "TES"   ; or "AIRS", "IASI", etc.
  models    = (/"ENSEMBLE","CAM5","CAM6","ECHAM","GISS","GSM","LMDZ","MIROC","NICAM"/)

  latS = -45.   ; Southern latitude bound
  latN =  45.   ; Northern latitude bound
  lonW =   0.   ; Western longitude bound
  lonE = 360.   ; Eastern longitude bound

  nmod = dimsizes(models)
  nlev = 17
  dD_profiles = new((/nmod, nlev/), float)

  ;─────────────────────────────────────────────
  ; 2. Loop through models and compute area mean
  ;─────────────────────────────────────────────
  do i = 0, nmod-1
     fname = "cor_" + SAT + "_" + models(i) + "_5deg_z_swing.nc"
     f = addfile(dir_path + fname, "r")

     dD  = f->dD(0,:,:,:)    ; (lev,lat,lon)
     lat = f->lat
     lon = f->lon
     p   = f->p              ; pressure levels
     wgt = latRegWgt(lat, "float", 0)

     lat_idx = ind(lat.ge.latS .and. lat.le.latN)
     lon_idx = ind(lon.ge.lonW .and. lon.le.lonE)
     dD_sub  = dD(:,lat_idx,lon_idx)
     wgt_sub = wgt(lat_idx)

     dD_profiles(i,:) = wgt_areaave_Wrap(dD_sub, wgt_sub, 1.0, 0)
     delete(f)
  end do

  ;─────────────────────────────────────────────
  ; 3. Output vertical profiles
  ;─────────────────────────────────────────────
  print("Pressure levels (hPa):")
  print(p)
  print("Area-weighted δD vertical profiles for each model:")
  do i = 0, nmod-1
     print(models(i) + ": " + dD_profiles(i,:))
  end do

  ; Optional: save results for later plotting
  ; f_out = addfile("vertical_dD_profiles.nc", "c")
  ; f_out->pressure = p
  ; f_out->dD_profiles = dD_profiles
  ; f_out->model_names = models

end

