# Recovered specification; loop and benchmark output added.
source('analysis/common.R')
results <- lapply(names(contrasts), function(name) {
  df <- contrast_data(contrasts[[name]])
  did <- feols(LnPrice ~ Treatment * Post2005 | LSOA + Year, data=df, cluster='LSOA')
  ct <- coeftable(did)['Treatment:Post2005',]
  data.frame(contrast=name, estimate=unname(ct[1]), std_error=unname(ct[2]), p_value=unname(ct[4]), observations=nobs(did))
})
results <- do.call(rbind,results)
write.csv(results,'results/did_fixest.csv',row.names=FALSE)
print(results)
