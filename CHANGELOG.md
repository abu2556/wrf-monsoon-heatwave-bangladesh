# Changelog
## v2.0.1 (2026-12-20)
Same code as v2.0.0; corrected release (Zenodo metadata file updated, stray folders removed).

## v2.0.0 (2026-12-20)
Matches the manuscript submitted to Natural Hazards Research.
- Two configurations added for all four events: Exp7 Tiedtke (`cu_physics = 6`) and Exp8 without a cumulus scheme
  (`cu_physics = 0`, `w_damping = 1`); `run_all_schemes.sh` runs all eight, 32 runs in all.
- NB1-NB4 read eight experiments per event and write to `MyDrive/paper_MAP8/`.
- NB4: new last cell (Part F), leave-one-configuration-out test of the sunshine + rain relation, out-of-sample R2 for every
  regression variant, and the pooled rows of Supplementary Tables S10 and S12; it lists the values expected in the manuscript.
- NB3: figures for eight configurations, numbered as in the manuscript; shorter axis titles.
- Author list updated (Pronab Das added); title updated to the manuscript title.

## v1.0.0 (2026-12-12)
First release, matching the submitted manuscript.
- WRF/WPS namelists for the four events, GFS download script, six-scheme run script, NCL post-processing.
- Four-event analysis notebooks NB0-NB4 (station verification, CERES and IMERG checks, interpolation test,
  bias decomposition, hourly CERES, sunshine + rain regression, figures).
