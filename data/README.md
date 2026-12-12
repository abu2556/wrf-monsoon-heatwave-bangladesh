# Data

| Data | Source | Used in |
|---|---|---|
| BMD daily Tmax, 3-hourly temperature, RH and rainfall | Bangladesh Meteorological Department, on request (not redistributed here) | NB0 |
| `bmd_station_master_list.csv` | station names, divisions and checked coordinates for the 48 stations, with the name each station has in each BMD file | NB0-NB4 |
| NCEP GFS 0.25-degree analyses | NOAA Open Data on AWS (`wrf/get_gfs.sh`) | WRF |
| CERES SYN1deg-Day and SYN1deg-1Hour Edition 4B | NASA Langley ASDC, via `earthaccess` (Earthdata login) | NB2, NB4 |
| IMERG Final Run V07 daily (GPM_3IMERGDF) | NASA GES DISC, via `earthaccess` | NB2 |
| Bangladesh boundary (`bgd_boundary.geojson`) | national boundary GeoJSON; place it in the `bithi` folder | NB1-NB4 |

## Google Drive layout expected by the notebooks
```
MyDrive/
  JulAug2023/  WRF_Heatwave_Hourly1-6.nc  + observed_event_*_fixed.csv (written by NB0)
  Jarin/       WRF_Heatwave_Hourly1-6.nc  + raw BMD files + observed files     (24-26 Jun 2024)
  bithi/       WRF_Heatwave_Hourly1-6.nc  + bmd_station_master_list.csv, bgd_boundary.geojson (26-28 Jul 2024)
  Sep2024/     WRF_Heatwave_Hourly1-6.nc  + observed files                    (19-21 Sep 2024)
  paper_MAP/   NB1, NB2, NB4, NB3 output folders (created by the notebooks)
```
