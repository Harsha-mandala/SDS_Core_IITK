### Worksheet 7 ###

## Question 1 ##

library(tidyverse)
library(rvest)

# page of 100 movies
html = read_html("https://editorial.rottentomatoes.com/guide/best-netflix-movies-to-watch-right-now/")

# getting a tag in title column
website = html %>% 
  html_elements(".article_movie_title a") %>% 
  html_attr("href")

num_movies = length(website)
revs = numeric(length = length(website))
tomato = numeric(length = length(website))
popcorn = numeric(length = length(website))
audrevs = numeric(length = length(website))

for(i in 1:num_movies)
{
  html_movie = read_html(website[i])
  revs[i] = html_movie %>% 
    html_elements("rt-link[slot = criticsReviews]") %>%
    html_text()
  tomato[i] = html_movie %>% 
    html_elements("rt-button[slot = criticsScore]") %>%
    html_text()
  audrevs[i] = html_movie %>% 
    html_elements("rt-link[slot = audienceReviews]") %>%
    html_text()
  popcorn[i] = html_movie %>% 
    html_elements("rt-button[slot = audienceScore]") %>%
    html_text()
}





