# Adapted from recovered pre-period code; explicit LSOA clustering and joint test added.
source('analysis/common.R')
for (name in names(contrasts)) {
  df <- subset(contrast_data(contrasts[[name]]), Year >= 2000 & Year <= 2004)
  model <- feols(LnPrice ~ i(Year, Treatment, ref=2004) | LSOA + Year, data=df, cluster='LSOA')
  capture.output(summary(model), wald(model, keep='Year::'), file=file.path('results',paste0('pretrends_',name,'.txt')))
}
