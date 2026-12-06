# WRF cumulus schemes in two monsoon-season heatwaves over Bangladesh — analysis code

Analysis notebooks for the study of six WRF-ARW v4.7.1 cumulus schemes in two monsoon-season heatwaves over Bangladesh
(24–26 June and 26–28 July 2024), evaluated against BMD stations, IMERG rainfall and CERES surface shortwave radiation.

All notebooks run in Google Colab and read their inputs from Google Drive.

## Notebooks (run in this order)

| Notebook | What it does |
|---|---|
| `NB0_refine_BMD_station_data` | Refines and quality-controls the BMD station data of the two events. The July files are rebuilt from the raw files and must match the files of the earlier July evaluation before the June files are written. |
| `NB1_two_event_evaluation` | Station evaluation of the 12 runs (Tmax, 3-hourly temperature, RH, rainfall); model values by bicubic interpolation; station-block bootstrap; surface energy budget. Reproduces the published July evaluation with nearest-grid-point values before computing new results. |
| `NB2_IMERG_and_daily_CERES` | IMERG Final daily V07 rainfall and CERES SYN1deg-Day Edition 4B surface shortwave (daily means). Needs a NASA Earthdata login. |
| `NB3_figures` | Publication figures (EPS charts, 600-dpi TIFF maps, PNG previews). Needs NB1, NB2 and NB4 outputs. |
| `NB4_interpolation_bias_hourly_CERES` | Comparison of four interpolation methods (nearest, bilinear, inverse-distance, bicubic) under a rule fixed in advance; bias decomposition and leave-one-event-out bias correction; hourly comparison with CERES SYN1deg-1Hour Edition 4B after first-order conservative remapping. Needs a NASA Earthdata login. |

## Expected folder layout in Google Drive (`/content/drive/MyDrive`)

```
event_2024_06/                     June event
    *WRF_Heatwave_Hourly1.nc … 6.nc  post-processed WRF output (Exp1 KF, Exp2 BMJ, Exp3 GF, Exp4 KF-CuP, Exp5 MSKF, Exp6 KSAS)
    raw BMD files (for NB0) and observed_event_*_fixed.csv (written by NB0)
event_2024_07/                     July event
    *WRF_Heatwave_Hourly1.nc … 6.nc
    observed_event_*_fixed.csv
    bmd_station_master_list.csv
    …/bgd_boundary.geojson         Bangladesh outline
paper_MAP/NB1 … NB4/               outputs (created by the notebooks)
```

The six experiments differ only in `cu_physics` (1, 2, 3, 10, 11, 14); file `WRF_Heatwave_HourlyN.nc` is experiment N in both events.

## Data

- **WRF output** (12 post-processed NetCDF files, about 1.2 GB): Zenodo, DOI to be added.
- **BMD station observations**: available from the Bangladesh Meteorological Department on request; not included here.
- **IMERG** (GPM_3IMERGDF V07, https://doi.org/10.5067/GPM/IMERGDF/DAY/07) and **CERES** SYN1deg-Day and SYN1deg-1Hour Edition 4B
  (https://doi.org/10.5067/TERRA-AQUA-NOAA20/CERES/SYN1DEGDAY_L3.004B, https://doi.org/10.5067/TERRA-AQUA-NOAA20/CERES/SYN1DEG-1HOUR_L3.004B)
  are downloaded by NB2 and NB4 from NASA Earthdata (free account needed).

## Use of artificial intelligence

The analysis code was developed with the help of an AI assistant, Claude Opus 5.5 (Anthropic). The authors ran all the code,
checked its output, including the exact reproduction of the published July evaluation by NB1, and take full responsibility for it.

## Citation

See `CITATION.cff`. The Zenodo DOI of this repository will be added on its first release.

## Licence

MIT (see `LICENSE`).
