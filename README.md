# WRF cumulus parameterization in four monsoon-season heatwaves over Bangladesh: configuration and analysis code

Code and configuration for:

> Awal R, Mojumder MAB, Bithi AJ, Das P, Chaki S, Tasnim J, Sen AK. *Cumulus parameterization in WRF simulations of monsoon-season heatwaves over Bangladesh: temperature, surface shortwave radiation and rainfall.* Submitted to Natural Hazards Research.

Eight WRF-ARW v4.7.1 configurations (seven cumulus schemes and one run without a cumulus scheme) are run for four heatwaves (30 Jul-1 Aug 2023, 24-26 Jun 2024, 26-28 Jul 2024, 19-21 Sep 2024), 32 runs in all, and evaluated against BMD stations, CERES surface shortwave radiation, IMERG rainfall and BMD rain gauges.

| Exp | File | cu_physics | w_damping | Configuration |
|---|---|---|---|---|
| 1 | WRF_Heatwave_Hourly1.nc | 1 | 0 | Kain-Fritsch (KF) |
| 2 | WRF_Heatwave_Hourly2.nc | 2 | 0 | Betts-Miller-Janjic (BMJ) |
| 3 | WRF_Heatwave_Hourly3.nc | 3 | 0 | Grell-Freitas (GF) |
| 4 | WRF_Heatwave_Hourly4.nc | 10 | 0 | KF with cumulus potential (KF-CuP) |
| 5 | WRF_Heatwave_Hourly5.nc | 11 | 0 | Multi-scale KF (MSKF) |
| 6 | WRF_Heatwave_Hourly6.nc | 14 | 0 | KIAPS SAS (KSAS) |
| 7 | WRF_Heatwave_Hourly7.nc | 6 | 0 | Tiedtke |
| 8 | WRF_Heatwave_Hourly8.nc | 0 | 1 | No cumulus scheme (NoCU) |

Exp8 alone uses `w_damping = 1`: without it the September 2024 run stopped when the vertical Courant number exceeded 2 in a strong updraft. It is used in all four NoCU runs and in no other run.

## Contents
```
wrf/        namelists per event, GFS download, run script for the eight configurations, NCL post-processing
notebooks/  Google Colab notebooks, run in this order:
            NB0  BMD raw files -> station observation files per event
            NB1  station verification (Tmax, 3-hourly T, RH, rain), bootstrap, regional, diurnal
            NB2  IMERG and CERES (daily) comparison
            NB4  interpolation test, bias decomposition, hourly CERES, sunshine + rain regression,
                 leave-one-event-out and leave-one-configuration-out tests
            NB3  publication figures (Figs 1-10)
data/       station master list and data sources
```

## Running the analysis
Open each notebook in Google Colab with the Drive layout in `data/README.md`. NB2 and NB4 download CERES and IMERG with `earthaccess` and ask for an Earthdata login. Each notebook prints check lines (for example, NB4 reproduces NB1 station pairs exactly), and the last cell of NB4 lists the values it should print for the manuscript's Table 5 and Supplementary Tables S10, S12 and S14. All outputs are written to `MyDrive/paper_MAP8/`.

## Data
- **WRF output** (32 post-processed NetCDF files, `WRF_Heatwave_HourlyN.nc`, N = 1-8 per event, about 101 MB each): available from the corresponding author on reasonable request.
- **BMD station observations**: available from the Bangladesh Meteorological Department on request; not included here.
- **IMERG** (GPM_3IMERGDF V07, https://doi.org/10.5067/GPM/IMERGDF/DAY/07) and **CERES** SYN1deg-Day and SYN1deg-1Hour Edition 4B
  (https://doi.org/10.5067/TERRA-AQUA-NOAA20/CERES/SYN1DEGDAY_L3.004B, https://doi.org/10.5067/TERRA-AQUA-NOAA20/CERES/SYN1DEG-1HOUR_L3.004B)
  are downloaded by NB2 and NB4 from NASA Earthdata (free account needed).
- Drive layout and other sources: `data/README.md`.

## Citation
Archived on Zenodo: https://doi.org/10.5281/zenodo.25120897 (all versions; resolves to the latest). Version 2.0.1 (https://doi.org/10.5281/zenodo.25452693) matches the manuscript submitted to Natural Hazards Research. See `CITATION.cff` for the full citation.

## Requirements
WRF-ARW v4.7.1, WPS v4.6.0, NCL (conda-forge `ncl`); Python 3 with numpy, pandas, scipy, netCDF4, matplotlib, cartopy, earthaccess, pyhdf (installed by the notebooks).

## Use of artificial intelligence
The analysis code was developed with the help of an AI assistant, Claude Opus 5.5 (Anthropic). The authors ran all the code, checked its output against the check lines printed by each notebook, and take full responsibility for it.

## Contact
Md Abu Basir Mojumder, Department of Meteorology, University of Dhaka (abubaser-2-2021012705@met.du.ac.bd, ORCID https://orcid.org/0009-0004-2929-3510)

## Licence
MIT (see `LICENSE`). BMD station data are not included and remain subject to BMD's terms.
