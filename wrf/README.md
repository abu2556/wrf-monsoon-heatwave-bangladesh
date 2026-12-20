# WRF set-up

All 32 simulations (4 events x 8 configurations: seven cumulus schemes and one run without a cumulus scheme) use WRF-ARW v4.7.1
and WPS v4.6.0 with the namelists in `events/`. Only the dates (per event) and `cu_physics` (set by `run_all_schemes.sh`) differ,
except that Exp8 (no cumulus scheme, `cu_physics = 0`) also uses `w_damping = 1`, also set by the script: without it the
September 2024 run stopped when the vertical Courant number exceeded 2 in a strong updraft.

## Build (Ubuntu, GNU compilers)
- netCDF-C 4.7.2 and netCDF-Fortran 4.5.2 built from source (`--disable-netcdf-4 --disable-shared`), MPICH from apt.
- WRF: `git clone --branch v4.7.1 --recurse-submodules https://github.com/wrf-model/WRF.git`, `./configure` -> option 34 (GNU dmpar), nesting 1, `./compile em_real`.
- WPS: `git clone --branch v4.6.0 https://github.com/wrf-model/WPS.git`, `./configure --build-grib2-libs` -> option 1, `./compile`.
- Static data: `geog_high_res_mandatory`. Set `geog_data_path` in `namelist.wps` (placeholder `WPS_GEOG_PATH`).
- `export WRFIO_NCD_LARGE_FILE_SUPPORT=1` (one 97-frame wrfout file exceeds 2 GB).

## Per event
1. `./get_gfs.sh <run start> <dir>` -> 33 GFS 0.25-degree files (see `events/events.csv` for run starts).
2. WPS with `events/<EVENT>/namelist.wps`: `geogrid.exe`, `link_grib.csh <dir>/*`, `Vtable.GFS`, `ungrib.exe`, `metgrid.exe` (33 met_em files; 34 metgrid levels, 4 soil levels).
3. Copy `events/<EVENT>/namelist.input` to `WRF/test/em_real`, link the met_em files, run `./run_all_schemes.sh <EVENT> <run start>`.
4. Post-process each `wrfN.nc` with `ncl_post.ncl` (set `INPUT_WRFOUT` and `OUTPUT_DIR`; output name `WRF_Heatwave_HourlyN.nc`, N = experiment number).
5. Check `ncdump -h wrfN.nc | grep -E ':CU_PHYSICS|:W_DAMPING'` against the table in the main README.

Run time on a 4-core PC: about 2.8 h per 96-h simulation with 4 MPI processes.
