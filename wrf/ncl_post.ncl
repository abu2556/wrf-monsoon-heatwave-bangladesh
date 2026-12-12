; ==============================================================
; WRF Heatwave Post-Processing
; ONE WRF FILE
; HOURLY OUTPUT PRESERVED
; ==============================================================

load "$NCARG_ROOT/lib/ncarg/nclscripts/csm/gsn_code.ncl"
load "$NCARG_ROOT/lib/ncarg/nclscripts/wrf/WRFUserARW.ncl"

begin

    ; ==========================================================
    ; USER CONFIGURATION
    ; ==========================================================

    input_file  = "INPUT_WRFOUT"        ; e.g. ~/Build-WRF/OUTPUT_Jun24/Exp1/wrf1.nc

    output_dir  = "OUTPUT_DIR/"         ; e.g. ~/Build-WRF/OUTPUT_Jun24/Exp1/

    output_file = output_dir + "WRF_Heatwave_Hourly1.nc"


    ; ==========================================================
    ; CREATE OUTPUT DIRECTORY
    ; ==========================================================

    system("mkdir -p " + output_dir)


    ; ==========================================================
    ; OPEN INPUT WRF FILE
    ; ==========================================================

    print(" ")
    print("==============================================")
    print("Opening WRF file:")
    print(input_file)
    print("==============================================")

    a = addfile(input_file, "r")


    ; ==========================================================
    ; GET BASIC INFORMATION
    ; ==========================================================

    print(" ")
    print("WRF file information:")
    print(a)


    ; ==========================================================
    ; CREATE OUTPUT FILE
    ; ==========================================================

    system("rm -f " + output_file)

    fout = addfile(output_file, "c")


    ; ==========================================================
    ; 1. TIME
    ; ==========================================================

    ; Preserve WRF Times variable
    Times = a->Times

    fout->Times = Times

    delete(Times)


    ; ==========================================================
    ; 2. 2-METER TEMPERATURE
    ; ==========================================================

    print("Extracting T2...")

    T2 = a->T2 - 273.15

    T2@long_name = "2-meter Air Temperature"
    T2@units     = "degC"

    fout->T2 = T2

    delete(T2)


    ; ==========================================================
    ; 3. 2-METER RELATIVE HUMIDITY
    ; ==========================================================

    print("Extracting RH2...")

    RH2 = wrf_user_getvar(a, "rh2", -1)

    RH2@long_name = "2-meter Relative Humidity"
    RH2@units     = "percent"

    fout->RH2 = RH2

    delete(RH2)


    ; ==========================================================
    ; 4. 2-METER SPECIFIC HUMIDITY
    ; ==========================================================

    print("Extracting Q2...")

    Q2 = a->Q2

    Q2@long_name = "2-meter Specific Humidity"
    Q2@units     = "kg kg-1"

    fout->Q2 = Q2

    delete(Q2)


    ; ==========================================================
    ; 5. SURFACE PRESSURE
    ; ==========================================================

    print("Extracting PSFC...")

    PSFC = a->PSFC / 100.0

    PSFC@long_name = "Surface Pressure"
    PSFC@units     = "hPa"

    fout->PSFC = PSFC

    delete(PSFC)


    ; ==========================================================
    ; 6. 10-METER U WIND
    ; ==========================================================

    print("Extracting U10...")

    U10 = a->U10

    U10@long_name = "10-meter East-West Wind"
    U10@units     = "m s-1"

    fout->U10 = U10

    delete(U10)


    ; ==========================================================
    ; 7. 10-METER V WIND
    ; ==========================================================

    print("Extracting V10...")

    V10 = a->V10

    V10@long_name = "10-meter North-South Wind"
    V10@units     = "m s-1"

    fout->V10 = V10

    delete(V10)


    ; ==========================================================
    ; 8. 10-METER WIND SPEED
    ; ==========================================================

    print("Calculating 10-meter wind speed...")

    WSPD10 = sqrt(a->U10^2 + a->V10^2)

    WSPD10@long_name = "10-meter Wind Speed"
    WSPD10@units     = "m s-1"

    fout->WSPD10 = WSPD10

    delete(WSPD10)


    ; ==========================================================
    ; 9. DOWNWARD SHORTWAVE RADIATION
    ; ==========================================================

    print("Extracting SWDOWN...")

    SWDOWN = a->SWDOWN

    SWDOWN@long_name = "Downward Shortwave Radiation"
    SWDOWN@units     = "W m-2"

    fout->SWDOWN = SWDOWN

    delete(SWDOWN)


    ; ==========================================================
    ; 10. DOWNWARD LONGWAVE RADIATION
    ; ==========================================================

    print("Extracting GLW...")

    GLW = a->GLW

    GLW@long_name = "Downward Longwave Radiation"
    GLW@units     = "W m-2"

    fout->GLW = GLW

    delete(GLW)


    ; ==========================================================
    ; 11. SENSIBLE HEAT FLUX
    ; ==========================================================

    print("Extracting HFX...")

    HFX = a->HFX

    HFX@long_name = "Sensible Heat Flux"
    HFX@units     = "W m-2"

    fout->HFX = HFX

    delete(HFX)


    ; ==========================================================
    ; 12. LATENT HEAT FLUX
    ; ==========================================================

    print("Extracting LH...")

    LH = a->LH

    LH@long_name = "Latent Heat Flux"
    LH@units     = "W m-2"

    fout->LH = LH

    delete(LH)


    ; ==========================================================
    ; 13. ACCUMULATED PRECIPITATION
    ; ==========================================================

    print("Extracting accumulated precipitation...")

    RAIN = a->RAINC + a->RAINNC

    RAIN@long_name = "Accumulated Total Precipitation"
    RAIN@units     = "mm"

    fout->RAIN = RAIN

    delete(RAIN)


    ; ==========================================================
    ; 14. LATITUDE
    ; ==========================================================

    print("Extracting latitude...")

    XLAT = a->XLAT(0,:,:)

    XLAT@long_name = "Latitude"
    XLAT@units     = "degrees_north"

    fout->XLAT = XLAT

    delete(XLAT)


    ; ==========================================================
    ; 15. LONGITUDE
    ; ==========================================================

    print("Extracting longitude...")

    XLONG = a->XLONG(0,:,:)

    XLONG@long_name = "Longitude"
    XLONG@units     = "degrees_east"

    fout->XLONG = XLONG

    delete(XLONG)


    ; ==========================================================
    ; CLOSE FILES
    ; ==========================================================

    delete(a)
    delete(fout)


    ; ==========================================================
    ; COMPLETE
    ; ==========================================================

    print(" ")
    print("================================================")
    print("SUCCESS")
    print("================================================")
    print("Input:")
    print(input_file)
    print(" ")
    print("Output:")
    print(output_file)
    print(" ")
    print("Hourly heatwave variables extracted.")
    print("================================================")

end
