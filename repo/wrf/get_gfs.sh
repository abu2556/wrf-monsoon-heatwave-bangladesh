#!/bin/bash
# Download the NCEP GFS 0.25-degree input for one 96-h run from the NOAA Open Data archive on AWS:
# analyses (f000) at 00/06/12/18 UTC plus the 3-h forecast (f003) of each cycle -> 33 files, every 3 h.
# Usage: ./get_gfs.sh START_DATE OUT_DIR      e.g.  ./get_gfs.sh 2024-06-23 ~/Build-WRF/DATA/GFS_Jun24
set -e
START=$1; OUT=$2
[ -z "$START" ] || [ -z "$OUT" ] && { echo "usage: $0 YYYY-MM-DD OUT_DIR"; exit 1; }
mkdir -p "$OUT"; cd "$OUT"
BASE=https://noaa-gfs-bdp-pds.s3.amazonaws.com
get() {   # $1 = YYYYMMDD, $2 = cycle HH, $3 = forecast hour FFF
  f=gfs.t${2}z.pgrb2.0p25.f$3
  [ -s "${1}_${f}" ] || curl -fsS -o "${1}_${f}" "$BASE/gfs.$1/$2/atmos/$f"
  echo "${1}_${f}"
}
for d in 0 1 2 3; do
  ymd=$(date -u -d "$START + $d day" +%Y%m%d)
  for hh in 00 06 12 18; do get $ymd $hh 000; get $ymd $hh 003; done
done
get $(date -u -d "$START + 4 day" +%Y%m%d) 00 000
echo "files: $(ls | wc -l) (expected 33)"
