#!/bin/bash
# Run real.exe and wrf.exe for the eight configurations of one event.
# Usage (from WRF/test/em_real, with the event's met_em files linked and its namelist.input copied here):
#   nohup ./run_all_schemes.sh Jun24 2024-06-23 > run_Jun24.log 2>&1 &
# Exp number -> cu_physics: 1 KF (1), 2 BMJ (2), 3 GF (3), 4 KF-CuP (10), 5 MSKF (11), 6 KSAS (14),
#                           7 Tiedtke (6), 8 NoCU = no cumulus scheme (0)
# Exp8 alone uses w_damping = 1 in all four events: without it the September 2024 NoCU run stopped when the vertical
# Courant number exceeded 2 in a strong updraft. All other experiments use w_damping = 0, as in the namelists in events/.
EVENT=$1; START=$2
NP=4                                  # number of physical cores (lscpu: cores per socket x sockets)
OUT=$HOME/Build-WRF/OUTPUT_$EVENT
[ -z "$EVENT" ] || [ -z "$START" ] && { echo "usage: $0 EVENT YYYY-MM-DD"; exit 1; }
for triple in "1 1 0" "2 2 0" "3 3 0" "4 10 0" "5 11 0" "6 14 0" "7 6 0" "8 0 1"; do
  set -- $triple; EXP=$1; CU=$2; WD=$3
  echo "===== $EVENT Exp$EXP  cu_physics=$CU  w_damping=$WD  $(date) ====="
  sed -i "s/^ *cu_physics *=.*/ cu_physics = ${CU},/" namelist.input
  sed -i "s/^ *w_damping *=.*/ w_damping = ${WD},/" namelist.input
  grep -E "cu_physics|w_damping" namelist.input
  rm -f wrfinput_d01 wrfbdy_d01 wrfout_d01_* rsl.*
  mpirun -np $NP ./real.exe
  grep -q "SUCCESS COMPLETE REAL_EM" rsl.out.0000 || { echo "real.exe FAILED Exp$EXP"; exit 1; }
  mpirun -np $NP ./wrf.exe
  grep -q "SUCCESS COMPLETE WRF" rsl.out.0000 || { echo "wrf.exe FAILED Exp$EXP"; exit 1; }
  mkdir -p $OUT/Exp$EXP
  mv wrfout_d01_${START}_00:00:00 $OUT/Exp$EXP/wrf$EXP.nc
  cp namelist.input rsl.out.0000 rsl.error.0000 $OUT/Exp$EXP/
  echo "===== Exp$EXP done $(date) ====="
done
sed -i "s/^ *w_damping *=.*/ w_damping = 0,/" namelist.input   # leave the namelist as it was found
