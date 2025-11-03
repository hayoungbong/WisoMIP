;------------------------------------------------------------
; WisoMIP Core Representative Script
; Regression maps of VAR vs multiple climate indices
;------------------------------------------------------------
load "$NCARG_ROOT/lib/ncarg/nclscripts/csm/contributed.ncl"
begin
  ;----------------------------------------------
  ; 1. Settings
  ;----------------------------------------------
  VAR   = "d18Op"
  MODEL = "ENSEMBLE"
  fpath = "/.../"
  f     = addfile(fpath + "Total." + MODEL + "_Monthly.nc", "r")
  proj  = f->$VAR$(0:503,:,:)   ; target variable

  ;----------------------------------------------
  ; 2. Read 10-column index file (Nino3.4, PDO … SAM)
  ;----------------------------------------------
  txt_file = "./data_index_all_10columns.txt"
  data = asciiread(txt_file, (/504, 10/), "float")
  nino34 = data(:,0)
  dmi    = data(:,6)
  pdo    = data(:,1)
  pna    = data(:,3)
  nao    = data(:,2)
  amo    = data(:,5)
  ao     = data(:,4)
  sam    = data(:,9)

  ;----------------------------------------------
  ; 3. Standardize variables and compute regression
  ;----------------------------------------------
  proj = dim_standardize_n_Wrap(proj,0,0)

  indices = (/nino34, dmi, pdo, pna, nao, amo, ao, sam/)
  names   = (/"NINO3.4","DMI","PDO","PNA","NAO","AMO","AO","SAM"/)
  nidx    = dimsizes(indices)

  result = new((/nidx, dimsizes(proj(0,:,:))/), float)
  prob   = new((/nidx, dimsizes(proj(0,:,:))/), float)

  do n=0, nidx-1
     t_series = dim_standardize(indices(n,:),0)
     rc = regCoef_n(t_series, proj, 0, 0)
     tval = onedtond(rc@tval, dimsizes(rc))
     df   = onedtond(rc@nptxy, dimsizes(rc)) - 2
     pval = betainc(df/(df+tval^2), df/2.0, 0.5)
     result(n,:,:) = rc
     prob(n,:,:)   = pval
  end do

  ;----------------------------------------------
  ; 4. Save minimal outputs for reproducibility
  ;----------------------------------------------
  f_out = addfile("regression_core_" + VAR + ".nc", "c")
  f_out->regression = result
  f_out->prob       = prob
  f_out->index_name = names
end

