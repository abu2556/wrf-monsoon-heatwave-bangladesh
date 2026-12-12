# WRF cumulus schemes in four monsoon-season heatwaves over Bangladesh: configuration and analysis code

Code and configuration for:

> Awal R, Mojumder MAB, Bithi AJ, Tasnim J, Chaki S, Sen A. *Compensating errors behind the best-performing cumulus scheme in WRF simulations of monsoon-season heatwaves over Bangladesh.* Submitted to Meteorology and Atmospheric Physics.

Six WRF-ARW v4.7.1 cumulus schemes are run for four heatwaves (30 Jul-1 Aug 2023, 24-26 Jun 2024, 26-28 Jul 2024, 19-21 Sep 2024) and evaluated against BMD stations, CERES surface shortwave radiation and IMERG rainfall.

| Exp | File | cu_physics | Scheme |
|---|---|---|---|
| 1 | WRF_Heatwave_Hourly1.nc | 1 | Kain-Fritsch (KF) |
| 2 | WRF_Heatwave_Hourly2.nc | 2 | Betts-Miller-Janjic (BMJ) |
| 3 | WRF_Heatwave_Hourly3.nc | 3 | Grell-Freitas (GF) |
| 4 | WRF_Heatwave_Hourly4.nc | 10 | KF with cumulus potential (KF-CuP) |
| 5 | WRF_Heatwave_Hourly5.nc | 11 | Multi-scale KF (MSKF) |
| 6 | WRF_Heatwave_Hourly6.nc | 14 | KIAPS SAS (KSAS) |

## Contents
```
wrf/        namelists per event, GFS download, run script for the six schemes, NCL post-processing
notebooks/  Google Colab notebooks, run in this order:
            NB0  BMD raw files -> station observation files per event
            NB1  station verification (Tmax, 3-hourly T, RH, rain), bootstrap, regional, diurnal
            NB2  IMERG and CERES (daily) comparison
            NB4  interpolation test, bias decomposition, hourly CERES, sunshine + rain regression
            NB3  publication figures (Figs 1-10)
data/       station master list and data sources
```

## Running the analysis
Open each notebook in Google Colab with the Drive layout in `data/README.md`. NB2 and NB4 download CERES and IMERG with `earthaccess` and ask for an Earthdata login. Each notebook prints check lines (for example, NB4 reproduces NB1 station pairs exactly).

## Data
- **WRF output** (24 post-processed NetCDF files, `WRF_Heatwave_HourlyN.nc`, about 101 MB each): available from the corresponding author on reasonable request.
- **BMD station observations**: available from the Bangladesh Meteorological Department on request; not included here.
- **IMERG** (GPM_3IMERGDF V07, https://doi.org/10.5067/GPM/IMERGDF/DAY/07) and **CERES** SYN1deg-Day and SYN1deg-1Hour Edition 4B
  (https://doi.org/10.5067/TERRA-AQUA-NOAA20/CERES/SYN1DEGDAY_L3.004B, https://doi.org/10.5067/TERRA-AQUA-NOAA20/CERES/SYN1DEG-1HOUR_L3.004B)
  are downloaded by NB2 and NB4 from NASA Earthdata (free account needed).
- Drive layout and other sources: `data/README.md`.

## Citation
Archived on Zenodo: https://doi.org/10.5281/zenodo.25120898 (v1.0.0). See `CITATION.cff` for the full citation.

## Requirements
WRF-ARW v4.7.1, WPS v4.6.0, NCL (conda-forge `ncl`); Python 3 with numpy, pandas, scipy, netCDF4, matplotlib, cartopy, earthaccess, pyhdf (installed by the notebooks).

## Use of artificial intelligence
The analysis code was developed with the help of an AI assistant, Claude Opus 5.5 (Anthropic). The authors ran all the code, checked its output, including the exact reproduction of the earlier July 2024 evaluation by NB1, and take full responsibility for it.

## Contact
Md Abu Basir Mojumder, Department of Meteorology, University of Dhaka (abubaser-2-2021012705@met.du.ac.bd)

## Licence
MIT (see `LICENSE`). BMD station data are not included and remain subject to BMD's terms.
