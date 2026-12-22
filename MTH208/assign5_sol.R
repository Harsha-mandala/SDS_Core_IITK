#################################
## Solution to Assignment 5
#################################

library(tidyverse)
load("journal.Rdata")

# stat_journals

p <- ggplot(data = stat_journals, aes(x = `H index`, y = SJR, colour = Qs)) + 
  geom_point()+
  scale_x_log10() + 
  scale_y_log10() + 
  labs(y = "Log of SJR", x = "Log of H Index", colour = "Quality Index") + 
  ggtitle("Relationship between SJR/Hindex and Qs")
p
