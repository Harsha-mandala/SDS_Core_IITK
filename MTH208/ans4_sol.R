library(tidyverse)
library(rvest)

# Get html
html <- read_html("https://www.bbc.com/sport/olympics/paris-2024/medals")

# Table and the first table
tabs <- html %>% html_table()
medals <- tabs[[1]]

# Will first clean the countries
foo <- str_extract_all(medals$Country, "[A-Z]+")
Codes <- sapply(foo, function(t) nchar(t[1]))

# Getting names
country_names <- sapply(1:length(medals$Country), function(t) substr(medals$Country[t], start = Codes[t], stop = nchar(medals$Country[t])) )
# One country is wrong (it's ok if you got this wrong)
country_names[120] <- substr(medals$Country[120], start = 4, stop = nchar(medals$Country[120]))

# attaching column
medals$Country <- country_names

# Rearranging now
org <- medals %>% arrange(desc(TotalTotal), desc(GGold), desc(SSilver), desc(BBronze))

# rename
ByTotal <- org


# fixing ranks
Ranks <- numeric(length = 205)
r <- 1
Ranks[1] <- 1
for(i in 2:205)
{
  if( sum( ByTotal[i, -(1:2)] != ByTotal[i-1, -(1:2)]) > 0) 
  {
    Ranks[i] <- i
  } else{
   Ranks[i] <- Ranks[i-1]
  }

}

# Rearranging ranks
ByTotal$Rank <- Ranks

# Tester code
# ByTotal%>% slice(30:40)
