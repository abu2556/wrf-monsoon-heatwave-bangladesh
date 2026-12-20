#!/bin/bash
# Run real.exe and wrf.exe for the six cumulus schemes of one event.
# Usage (from WRF/test/em_real, with the event's met_em files linked and its namelist.input copied here):
#   nohup ./run_all_schemes.sh Jun24 2024-06-23 > run_Jun24.log 2>&1 &
# Exp number -> cu_physics: 1 KF (1), 2 BMJ (2), 3 GF (3), 4 KF-CuP (10), 5 MSKF (11), 6 KSAS (14)
EVENT=$1; START=$2
NP=4                                  # number of physical cores (lscpu: cores per socket x sockets)
OUT=$HOME/Build-WRF/OUTPUT_$EVENT
[ -z "$EVENT" ] || [ -z "$START" ] && { echo "usage: $0 EVENT YYYY-MM-DD"; exit 1; }
for pair in "1 1" "2 2" "3 3" "4 10" "5 11" "6 14"; do
  set -- $pair; EXP=$1; CU=$2
  echo "===== $EVENT Exp$EXP  cu_physics=$CU  $(date) ====="
  sed -i "s/^ *cu_physics *=.*/ cu_physics = ${CU},/" namelist.input
  grep "cu_physics" namelist.input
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
