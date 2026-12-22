## paste all your relevant code here
## Make sure your code runs without errors.
### Assignment 4 ###

library(rvest)
library(tidyverse)
library(dplyr)

html1 = read_html("https://www.bbc.com/sport/olympics/paris-2024/medals")

reqTable = html1 %>% html_table()
hi = reqTable[[1]]
cname = html1 %>% html_elements(".ssrcss-ymac56-CountryName.ew4ldjd0") %>% html_text()
hi$Country = cname
hi = arrange(hi,desc(TotalTotal),.by_group = TRUE)
