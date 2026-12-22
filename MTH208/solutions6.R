################################
## Solutions to Worksheet 6
################################
library(rvest)

###### Question 1
# loading html
html <- read_html("https://www.iitk.ac.in/math/visitors-post-doctoral-fellow")
# names are in head2 class
name <- html %>% html_elements(".head2") %>% html_text()
name

###### Question 2
html <- read_html("https://editorial.rottentomatoes.com/guide/best-netflix-movies-to-watch-right-now/")

# getting a tag in titlecolumn class and the text in there
name <- html %>%  
  html_elements(".article_movie_title a") %>%
  html_text()
length(name)

# Ranking
rank <- html %>%
  html_elements(".countdown-index") %>%
  html_text()

# Removing # using substring and changing to number
rank <- as.numeric(substring(rank, first = 2))


# score
score <- html %>%
  html_elements(".tMeterScore") %>%
  html_text()

# remove % and turn to numeric
extract <- strsplit(score, split = "%")
score <- sapply(extract, c) %>% as.numeric()

# year
year <- html %>%
  html_elements(".subtle.start-year") %>%
  html_text()

# remove brackets
year <- as.numeric(substr(year, start = 2, stop = 5))

# Director  (can be multiple directors)
dir <- html %>%  
  html_elements(".info.director")

# getting a list of directors for each movie
all_dirs <- sapply(dir, function(a) a %>% html_elements("a") %>% html_text())

# combine together
all_dirs <- sapply(all_dirs, paste, collapse = ", ")

# making the dataset
netflix <- data.frame("name" = name,
                    "year" = year,
                    "tomato_score" = score,
                    "rank" = rank,
                    "director" = all_dirs)


###### Question 3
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


