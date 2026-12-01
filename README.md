# Housing Market and Neighborhood-Level Responses to Olympic Investment: Evidence from London 2012

**Shaan Barai, Anderson Lee, Aryan Saksena, Akiv Shah**  
HIRT Research | February 2026 | Preliminary Working Paper

We thank Frankie Dillon for research guidance and mentorship.

## Research Overview

The economic effects of the Olympics remain heavily debated. While critics reference the billion-dollar “white elephant” infrastructure and the widespread displacement of residents, proponents allude to urban positive externalities and long-run growth.

This study evaluates the effects of Olympic-related spending on real estate prices as a measure of living standards and desirability. We employ Event-Study and Difference-in-Differences (DiD) models to estimate how proximity to Olympic venues affects neighborhood-level housing prices with varying levels of geographic exposure. Our completed analysis focuses entirely on the 2012 London Olympics.

Urban economics literature suggests that location-specific amenities are systematically capitalized into land and property prices (Cheshire & Sheppard, 1995). Because mega-events can change the amenity and disamenity profile of neighborhoods, housing markets offer an alternate method to measure how residents and investors value hosting-related changes. This capitalization logic provides the theoretical basis for using housing prices to infer the value residents place on Olympic-related changes to local environments.

Our study refines the spatial identification strategy in two ways. First, rather than relying on administrative borough boundaries, we construct exposure categories based on geographic proximity to Olympic venues at the LSOA level, allowing for substantially finer spatial variation. LSOA neighborhoods within boroughs are inherently heterogeneous, and localized effects may be diluted when aggregated at that scale. Second, we implement a dynamic event-study framework over a longer time period (2000–2012), enabling tests of pre-treatment trends and an examination of how exposure effects evolve through 2012.

## Data and Methodology

### Housing Prices and Olympic Exposure

We use event-study and Difference-in-Differences (DiD) models using annual 2000–2012 Lower Layer Super Output Area (LSOA) data sourced from the UK Office for National Statistics to estimate the causal impact of geographic exposure to Olympic venues on housing prices.

LSOAs are classified into high, medium, and low samples based on their geographic proximity to Olympic-related venues. Proximity is measured as the distance from an LSOA centroid to the nearest Olympic venue using the Haversine formula. To mitigate potential bias from LSOA boundary modifications, we restrict the geographic sample to LSOAs with unchanged boundaries between the 2001 and 2011 geographies.

| Exposure category | Distance percentile | Sample size | Average distance |
| --- | --- | ---: | ---: |
| High | Closest 10% | 60 | 2 km |
| Medium | 40th–60th percentile | 60 | 9 km |
| Low | 80th–100th percentile | 60 | 18 km |

When LSOAs are stratified by exposure category, we then randomly sample 60 LSOAs from each group to guarantee balanced representation. This discrete categorization allows us to compare results from different exposure comparisons and evaluate a possible exposure gradient.

We define the treatment year as 2005, since it corresponds to the official award of the Olympic Games.

### Event-Study Model

We estimate the following event-study model to examine how housing prices evolved across exposure groups over time and to assess the parallel trends assumption required for DiD:

$$
\ln(P_{it}) = \sum_{k \ne -1}\beta_k(\mathrm{Treatment}_i \times D_{k,it}) + \alpha_i + \lambda_t + \varepsilon_{it}
$$

where $P_{it}$ corresponds to median housing prices in LSOA $i$ in year $t$, specified in natural logarithms. Housing prices are in nominal terms. Common inflationary and nationwide housing market trends are absorbed by year fixed effects.

The coefficient $\beta_k$ captures the differential change in log housing prices in event time $k$, relative to the reference year 2004. LSOA fixed effects control for characteristics that do not change over time for each LSOA, such as pre-existing socioeconomic differences or structural amenities. Year fixed effects account for shocks affecting all LSOAs in a given year, including macroeconomic conditions and broader real estate trends.

### Difference-in-Differences Model

We then use the following DiD model to summarize the average post-treatment effect:

$$
\ln(P_{it}) = \beta(\mathrm{Treatment}_i \times \mathrm{Post}_t) + \alpha_i + \lambda_t + \varepsilon_{it}
$$

where $\mathrm{Post}_t$ is an indicator equal to 1 for years 2005 and later, and 0 for years 2000–2004. The coefficient $\beta$ captures the average post-2005 differential change in log housing prices between treated and comparison LSOAs. This interpretation relies on the assumption that, absent Olympic exposure, treated and comparison LSOAs would have followed parallel trends in housing prices.

The model includes LSOA fixed effects and year fixed effects. Standard errors are clustered at the LSOA level to allow within-LSOA shocks to be correlated over time.

### Exposure Contrasts

We perform the event-study and DiD model separately on three exposure contrasts: (i) High vs. Low, (ii) High vs. Medium, (iii) Medium vs. Low. The treatment group is defined as the higher exposure category, and the comparison group is the lower exposure category. This allows us to assess whether Olympic effects on the housing price market scale with exposure intensity.

All models are estimated using Ordinary Least Squares (OLS) with fixed effects. Modelling was performed in R using the `fixest` package. Geographic and housing data processing was performed in Python.

## Results

### Event-Study Estimates

In the working paper, before 2005, the coefficients stay close to zero and there is no clear divergence across exposure groups prior to the award. After 2005, the pattern shifts. The coefficients move upward over time, but not all at once. The change builds gradually across several years.

The High vs. Low comparison shows the clearest separation after 2005. The gap widens and remains elevated. The High vs. Medium and Medium vs. Low differences are smaller throughout, which suggests that areas with greater exposure experienced larger price effects.

### Difference-in-Differences Estimates

The following table reports the estimates from the February 2026 working paper.

| | High vs. Low | High vs. Medium | Medium vs. Low |
| --- | ---: | ---: | ---: |
| Treatment × Post (2005+) | 0.092 | 0.061 | 0.031 |
| Standard error | (0.017) | (0.020) | (0.016) |
| Observations | 1,502 | 1,493 | 1,525 |
| LSOA fixed effects | Yes | Yes | Yes |
| Year fixed effects | Yes | Yes | Yes |
| Clustered standard errors | LSOA | LSOA | LSOA |

The High vs. Low estimate of 0.092 corresponds to roughly a 9–10% difference in post-award housing prices between high- and low-exposure LSOAs, relative to the pre-2005 baseline. The High vs. Medium and Medium vs. Low contrasts are smaller in size, indicating that the magnitude of the estimated effect declines as exposure decreases.

All three DiD point estimates and observation counts have been independently reproduced using the archived analysis dataset in Python. The original R inference and event-study results remain to be revalidated. In particular, the Medium vs. Low contrast is not significant at the 5% level in the independent clustered Python check.

## Repository Structure

| Directory | Contents |
| --- | --- |
| [`notebooks/`](notebooks/) | LSOA boundary stability, venue distances, exposure classification, sampling, housing data filtering and panel construction |
| [`analysis/`](analysis/) | Parallel trends, event-study and difference-in-differences models in R; independent Python validation |
| [`data/`](data/) | Olympic venue coordinates, sampled LSOA identifiers and longitudinal housing price data |
| [`results/`](results/) | Independent replication results |
| [`docs/`](docs/) | Research implementation notes and limitations |

The archived panel contains 180 LSOAs and 2,340 LSOA-year rows, of which 2,260 contain observed log housing prices. The upstream data preparation code has not yet been validated end to end. Further details are provided in the [data documentation](data/README.md) and [implementation notes](docs/RECONSTRUCTION_NOTES.md).

## References

- Kavetsos, G. (2012). The impact of the London Olympics announcement on property prices. *Urban Studies*, 49(7), 1453–1470.
- Matheson, V. A. (2006). Mega-Events: The effect of the world's biggest sporting events on local, regional, and national economies. International Association of Sports Economists, Working Papers.
- Coates, D., & Matheson, V. A. (2009). Mega-events and housing costs: raising the rent while raising the roof? International Association of Sports Economists, Working Papers.
- Cheshire, P., & Sheppard, S. (1995). On the price of land and the value of amenities. *Economica*, 62(246), 247–267.
- Office for National Statistics. (2023). [Median house prices by lower layer super output area: HPSSA dataset 46](https://www.ons.gov.uk/peoplepopulationandcommunity/housing/datasets/medianpricepaidbylowerlayersuperoutputareahpssadataset46).
- Office for National Statistics. (2020, July 20). *Lower layer super output areas (December 2001) boundaries EW BFE.* [Dataset](https://geoportal.statistics.gov.uk/datasets/2e0353d746d64408b3637c8f5a7f9ca7_0/explore?location=52.837812%2C-2.487024%2C6)
- Office for National Statistics. (2020, December 7). *Lower layer super output areas (December 2011) boundaries EW BFC (V3).* [Dataset](https://geoportal.statistics.gov.uk/datasets/ons::lower-layer-super-output-areas-december-2011-boundaries-ew-bfc-v3/about)
