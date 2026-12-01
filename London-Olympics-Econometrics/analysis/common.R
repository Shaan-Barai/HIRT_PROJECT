library(fixest)
if (!file.exists('data/hirt_recovered_panel.csv')) stop('Run from repository root')
panel <- read.csv('data/hirt_recovered_panel.csv')
stopifnot(!anyDuplicated(panel[c('LSOA','Year')]))
dir.create('results', showWarnings=FALSE)
contrasts <- list(high_low=c('high','low'), high_medium=c('high','medium'), medium_low=c('medium','low'))
contrast_data <- function(groups) {
  df <- subset(panel, Exposure %in% groups & !is.na(LnPrice))
  df$Treatment <- as.integer(df$Exposure == groups[1])
  df$Post2005 <- as.integer(df$Year >= 2005)
  df
}
