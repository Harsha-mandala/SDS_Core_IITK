library(ggplot2)
library(tibble)

#set your working directory

load("journal.RData")

ggplot(stat_journals, aes(x=log10(stat_journals$`H index`),y=log10(stat_journals$SJR)))+
  geom_point()+
  labels(title = "Relationship between SJR/Hindex and Qs", xlab = "Log of H Index", ylab = "Log of SJR")## paste all your relevant code here
## Make sure your code runs without errors.
