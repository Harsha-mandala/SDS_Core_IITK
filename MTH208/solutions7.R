#####################################
## Solutions to Worksheet 7
#####################################
library(rvest)
library(tidyverse)

# Page of the 100 movies
html <- read_html("https://editorial.rottentomatoes.com/guide/best-netflix-movies-to-watch-right-now/")

# getting a tag in titlecolumn class and the text in there
website <- html %>%  
  html_elements(".article_movie_title a") %>%
  html_attr("href")

num_movies <- length(website)
revs <- numeric(length = length(website))
tomato <- numeric(length = length(website))
popcorn <- numeric(length = length(website))
audrevs <- numeric(length = length(website))



for(i in 1:num_movies)
{
  html_movie <- read_html(website[i])
  revs[i] <- html_movie %>% html_elements("rt-link[slot = criticsReviews]")%>%
    html_text()
  audrevs[i] <- html_movie %>% html_elements("rt-link[slot = audienceReviews]")%>%
    html_text()
  
  tomato[i] <- html_movie %>% html_elements("rt-button[slot = criticsScore]")%>%
     html_text()
  
  popcorn[i] <- html_movie %>% html_elements("rt-button[slot = audienceScore]")%>%
    html_text()
  
}


temp <- as.numeric(strsplit(revs[1], " ")[[1]])
temp[!is.na(temp)]

get_revs <- function(k)
{
  # extract all parts
  find_num <- as.numeric(strsplit(k, " ")[[1]])
  num <- find_num[!is.na(find_num)]
  # only return the numeric part
  return(num)
}


revs_clean <- numeric(length = 100)
audrevs_clean <- numeric(length = 100)
tomato_clean <- numeric(length = 100)
popcorn_clean <- numeric(length = 100)

for(i in 1:100)
{
  # Clean Reviews
  find_num <- as.numeric(strsplit(revs[i], " ")[[1]])
  revs_clean[i] <- find_num[!is.na(find_num)]
  
  # Clean Audience Reviews
  get_one <- strsplit(audrevs[i], "[+]")[[1]][1]
  
  # Find the number, remove the `+`, remove the , combine
  then <- tail(strsplit(get_one, " ")[[1]], 1)
  then <- paste0(strsplit(then, ",")[[1]], collapse = "")
  audrevs_clean[i] <- as.numeric(then)
  
  # One NA remains in the above
  
  # Removing %
  tomato_clean[i] <- substr(tomato[i], start = 1, stop = nchar(tomato[i]) - 1)
  popcorn_clean[i] <- substr(popcorn[i], start = 1, stop = nchar(popcorn[i]) - 1)
}


data <- data.frame(revs_clean, audrevs_clean, tomato_clean, popcorn_clean)
save(data,  file = "TomatoList.Rdata")


##### Problem 2  ####
# all poster links are available here
html <- read_html("https://editorial.rottentomatoes.com/guide/best-netflix-movies-to-watch-right-now/")

all_poster_links <- html %>% html_elements(".article_poster")%>%
  html_attr("src")

# let's get all the images loaded
# Some movie posters are not saved as .jpegs
# so I am downloading the files locally
# changing their names, and then loading them
# Movie 16 has no poster, so skipping it

# set working directory properly
library(imager)
posters <- list(length = length(all_poster_links))
for(i in (1:length(all_poster_links))[-c(16)])
{
  file = paste0("movie", i, ".jpeg")
  download.file(all_poster_links[i], file)
  posters[[i]] <- load.image(file)
}


# creating a function that calculates the distance from
# a given color. Code was in Worksheet 4 solutions
diff.col <- function(img, col)
{
  col.mat <- as.array(img[, , 1, ])
  dims <- dim(col.mat)
  
  # Calculate distance to given color
  dist <- matrix(0, nrow = dims[1], ncol = dims[2])
  for(i in 1:dims[1])
  {
    for(j in 1:dims[2])
    {
      # distance from the col give by user
      dist[i,j] <- norm(col.mat[i,j, ] - col, "2")
    }
  }
  # return the mean distance from color
  return(mean(dist))
}


## Now calculating distance average distance black
# I am going to calculate how dark a movie is
black <- numeric(length = 100)
for(i in c(1:100)[c(-16)])
{
  black[i] <- diff.col(posters[[i]], col = c(0,0,0))
  print(i)
}

# Any relationship between dark colors and ratings?
# possibly not!
plot(black, tomato_clean)

