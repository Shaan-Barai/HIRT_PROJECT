# London Olympics Econometrics

**Housing Market and Neighborhood-Level Responses to Olympic Investment: Evidence from London 2012**

HIRT research project · February 2026 working paper · replication materials reconstructed November 2026.

Authors: Shaan Barai, Anderson Lee, Aryan Saksena, Akiv Shah. Research guidance: Frankie Dillon.

## Research question

How did housing prices evolve in London neighborhoods with different levels of proximity to Olympic venues following the 2005 award of the 2012 Games? We study 180 geographically stable Lower Layer Super Output Areas (LSOAs), sampled across three exposure groups, over 2000–2012.

## Main results

| Contrast | Paper coefficient | Independent Python estimate | Observations |
|---|---:|---:|---:|
| High vs low | 0.092 | 0.091993 | 1,502 |
| High vs medium | 0.061 | 0.061102 | 1,493 |
| Medium vs low | 0.031 | 0.030930 | 1,525 |

The high–low estimate corresponds to approximately 9.6% higher relative prices after the award (exp(beta) − 1), conditional on the identifying assumptions. These are differential price changes, not direct measures of resident welfare. All three point estimates match the paper to its reported precision, and all observation counts match exactly. The Python check uses clustered standard errors; exact R inference remains unverified.

## Method

1. Identify unchanged 2001–2011 LSOAs with one-to-one boundary mappings and filter London centroids (historical count: 4,686).
2. Compute great-circle distances to ten Olympic locations using vectorized Haversine distances.
3. Classify nearest-venue distance percentiles: high ≤10th; medium 40th–60th; low ≥80th; exclude remaining intervals.
4. Use 60 sampled LSOAs per group. The archived sample IDs are authoritative for replication.
5. Construct annual log median nominal housing prices; retain missing values without imputation.
6. Estimate pairwise two-way fixed-effects DiD and event-study models with LSOA-clustered standard errors. Treatment starts in 2005; event-study reference is 2004.

## Reproduce the analysis

Run from the repository root. Python 3 and R are required for the respective routes.

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
python analysis/validate_replication.py
```

The Python check is independently executed and writes `results/did_python_validation.csv`.

For the original R model family:

```bash
Rscript -e 'install.packages("fixest", repos="https://cloud.r-project.org")'
Rscript analysis/run_all.R
```

R scripts generate pre-treatment diagnostics, event-study coefficient tables and plots, and DiD results in `results/`. R was not available in the recovery environment; these scripts still need execution and comparison with the working paper.

## Repository layout

- `notebooks/`: six upstream Python notebooks in processing order.
- `analysis/`: R models and independent Python validation.
- `data/`: archived panel, sample IDs, venue coordinates, and source instructions.
- `results/`: executed Python validation output.
- `docs/`: provenance, reconstruction decisions, and limitations.

The included panel is sufficient for statistical replication without downloading raw source data. The upstream notebooks require additional source files and a workbook-to-wide normalization step; they are not a verified end-to-end pipeline. See [data instructions](data/README.md) and [reconstruction notes](docs/RECONSTRUCTION_NOTES.md).

## Interpretation and limitations

Parallel trends cannot be established by failing to reject pre-treatment coefficients. Exposure is not randomized; random sampling within exposure groups does not eliminate confounding. Spatial spillovers, spatially correlated errors, heterogeneous housing transactions, missing prices, and alternative exposure thresholds merit sensitivity analysis. The panel has 2,340 potential observations and 2,260 nonmissing prices. The paper's significance statement that all DiD p-values are below 0.01 should be checked: the medium–low contrast is not significant at 5% in the independent clustered Python check. The working paper is not bundled pending author approval. Verify data redistribution rights and obtain co-author approval before making the repository public; no license is assigned here.
