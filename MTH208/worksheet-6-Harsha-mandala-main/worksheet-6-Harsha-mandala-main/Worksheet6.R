### Worksheet 6 ###

library(tidyverse)
library(rvest)
html <- read_html("https://www.iitk.ac.in/math/faculty")

# extracting all tags with class = head3. The
# "." indicates class.
name <- html_elements(html, ".head3")

# From all the head3 class, extracting all link tags
name <- html_elements(name, "a")
# Extracting the text associated with the links
name <- html_text(name)
## A faster way
name <- html_elements(html, ".head3 a")
name <- html_text(name)

name <- html %>% html_elements(".head3 a") %>% html_text()

## Question 1 ##

library(tidyverse)
library(rvest)
html2 = read_html("https://www.iitk.ac.in/math/visitors-post-doctoral-fellow")
name2 <- html2 %>% html_elements(".col-md-6.border-bottom.mb-3 b") %>% html_text()

## Question 2 ##

html3 <- read_html("https://editorial.rottentomatoes.com/guide/best-netflix-movies-to-watch-right-now")

#name
name = html3 %>%
  html_elements(".article_movie_title a") %>%
  html_text()

#rank
rank = html3 %>%
  html_elements(".countdown-index") %>%
  html_text()

#for removing hashtag
rank2 = substring(rank,first = 2) %>% as.numeric()

#year
year = html3 %>%
  html_elements(".subtle.start-year") %>%
  html_text()

#for removing brackets
year2 = substring(year,first = 2,last = 5) %>% as.numeric()

#dname
dname = html3 %>%
  html_elements(".info.director") 

all_dirs <- sapply(dname, function(a) a %>% html_elements("a") %>% html_text())
all_dirs <- sapply(all_dirs,paste, collapse = ", ")

#tscore
tscore = html3 %>%
  html_elements(".tMeterScore") %>%
  html_text()
extract = strsplit(tscore,split = "%")
tscore2 <- sapply(extract, c) %>% as.numeric()

netflix <- data.frame("name" = name,
                      "year" = year2,
                      "tomato_score" = tscore2,
                      "rank" = rank2,
                      "director" = all_dirs)

## Question 3 ##

tennis <- read_html("https://www.espn.com/tenis/rankings/_/tipo/wta")

tabless <- html_table(tennis)
table <- tabless[[1]]
clean.table <- data.frame("Rank" = table$RK, 
                          "Name" = table$NAME, 
                          "Points" = table$POINTS, 
                          "Age" = table$AGE)
points <- clean.table$Points
points <- gsub("," , "" , points)
points <- as.numeric(points)

clean.table$Points <- points

clean.table



