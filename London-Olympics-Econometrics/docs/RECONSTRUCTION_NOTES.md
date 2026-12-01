# Provenance and validation

This repository recovers a February 2026 research project after loss of the original local notebook files. It is a cleaned implementation, not a byte-for-byte archive.

| Component | Provenance |
|---|---|
| Stability and London filtering | Transcribed from existing GitHub notebook screenshot; paths/checks adapted |
| Haversine | Supplied historical function; nearest reduction and file I/O reconstructed |
| Venue coordinates | Supplied screenshot |
| Exposure classification | Supplied percentile function; file I/O added |
| Sampling | Original 20-row logic adapted to 60; seed 42 for final sample unverified; archived IDs used for downstream filtering |
| Workbook filtering | Adapted from supplied historical Python scripts |
| Panel construction | Reconstructed wide-to-long procedure; exact workbook-to-wide step unavailable |
| Pre-trends | Historical 2002 and 2004 reference variants; 2004 chosen to align with final paper; clustering and joint Wald test added |
| Event study and DiD | Recovered R formulas; pairwise loops and output paths added |
| Analysis panel | All three supplied markdown tables matched the recovered CSV exactly in a programmatic comparison |
| Python validation | New independent dummy-variable OLS implementation, executed successfully |

Missing prices are retained in the archive and omitted from model estimation. The final sample cannot be proved to come from the reconstructed random draw without original input ordering and seed. No geographic visualization code is included by request. R scripts were not executed because Rscript was unavailable. Notebook code was syntax-checked but the upstream notebooks were not run against original raw files.

## Paper corrections to review

The abstract refers to quarterly data, while the methodology and archived panel use annual data. The paper says all DiD p-values are below 0.01; the medium–low coefficient (0.031) and reported SE (0.016) are inconsistent with that claim under ordinary two-sided inference. Independent Python clustered inference gives p≈0.070 for medium–low; R inference should be checked before changing reported values. Python finite-sample covariance corrections need not match fixest. The nonmissing estimation panel is unbalanced despite equal numbers of sampled LSOAs across groups.

## Publication checklist

Confirm author permission, individual contribution statements, data redistribution permissions and licensing before public release. No paper PDF or unverified contribution claims are included.
