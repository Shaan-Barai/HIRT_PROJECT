# Data

## Included

- `hirt_recovered_panel.csv`: LSOA, Year, LnPrice (natural log nominal median price, already transformed), Exposure (high/medium/low). Transcribed from the three supplied archived tables without imputation. Blank prices remain missing.
- `hirt_sampled_lsoas.csv`: 180 distinct LSOA/exposure assignments, 60 per group.
- `olympic_venues.csv`: ten venue coordinate pairs from the supplied historical screenshot; coordinates are not independently geocoded.

## Upstream inputs (not included)

Place these under `data/raw/` using the names expected by the notebooks:

- `Lower_Layer_Super_Output_Area_(2001)_to_Lower_Layer_Super_Output_Area_(2011)_to_Local_Authority_District_(2011)_Lookup_in_England_and_Wales.csv` (LSOA01CD, LSOA11CD, CHGIND).
- `lsoa_2011_centroids.csv` (LSOA11CD, LSOA11NM, LAT, LONG_).
- `London_LSOA_Master.xlsx` (original multi-tab housing workbook with LSOA identifiers).

The paper cites ONS HPSSA dataset 46 (September 2023 release): https://www.ons.gov.uk/peoplepopulationandcommunity/housing/datasets/medianpricepaidbylowerlayersuperoutputareahpssadataset46

Boundary references from the paper:
- 2001: https://geoportal.statistics.gov.uk/datasets/2e0353d746d64408b3637c8f5a7f9ca7_0/explore
- 2011: https://geoportal.statistics.gov.uk/datasets/ons::lower-layer-super-output-areas-december-2011-boundaries-ew-bfc-v3/about

These are paper references, not verified exact download links for the historical lookup and centroid files. Confirm vintage, column definitions and redistribution terms before use.

Run notebooks in numbered order from the repository or notebooks directory. Intermediate files go to `data/build/`. After notebook 05, normalize the original annual median-price sheet into `data/build/housing_prices_wide.csv` with one row per archived LSOA and columns `LSOA11CD`, `exposure_bucket`, and `2000` through `2012`. Exact historical sheet headers are unknown, so this normalization is not automated. Notebook 06 checks membership and compares reconstructed values with the archived panel. Do not log the included panel again.
