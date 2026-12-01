# Recovered specification; loop and output paths added.
source('analysis/common.R')
for (name in names(contrasts)) {
  df <- contrast_data(contrasts[[name]])
  es <- feols(LnPrice ~ i(Year, Treatment, ref=2004) | LSOA + Year, data=df, cluster='LSOA')
  capture.output(summary(es), file=file.path('results',paste0('event_study_',name,'.txt')))
  write.csv(as.data.frame(coeftable(es)), file.path('results',paste0('event_study_',name,'.csv')))
  png(file.path('results',paste0('event_study_',name,'.png')),width=1400,height=900,res=150)
  iplot(es, ref.line=0, xlab='Year', main=paste('Event study:',name,'(ref = 2004)'))
  dev.off()
}
