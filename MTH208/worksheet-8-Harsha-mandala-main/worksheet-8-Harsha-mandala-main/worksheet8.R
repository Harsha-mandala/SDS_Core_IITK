### Worksheet 8 ###

library(dplyr)
library(tidyverse)
library(rvest)

## Question 1 and 2 ##

html = read_html("https://www.relianceiccrankings.com/ranking/womenodi/batting/")

dat = html %>%
  html_table()
# dat is a list of tables and we need 1st table for batting
batting = dat[[1]]
colnames(batting)[1] = "Ranking"
colnames(batting)[4] = "Country"

country = html %>%
  html_elements("tr img") %>%
  html_attr("alt")

batting$Country = country

#Column names
names(batting)

## Question 3 ##

starwars

starwars %>% filter(skin_color == "light", eye_color == "brown")

starwars %>% arrange(height, mass)

starwars %>% arrange(desc(height))

starwars %>% slice(5:10)

starwars %>% slice_head(n = 3)

starwars %>% select(hair_color, skin_color, eye_color)

starwars %>% select(ends_with("color"))

starwars %>%
  mutate(height_m = height / 100) %>%
  select(height_m, height, everything())

a1 <- group_by(starwars, species, sex)
a2 <- select(a1, height, mass)
a3 <- summarise(a2,
                height = mean(height, na.rm = TRUE),
                mass = mean(mass, na.rm = TRUE)
)

summarise(a2, count = n())

## Question 4 and 5 ##

mean(mtcars$disp)
mean(mtcars$hp)

g1 =group_by(mtcars, cyl)
g2 <- select(g1, disp, hp)
g3 <- summarise(g2,
                disp = mean(disp, na.rm = TRUE),
                hp = mean(hp, na.rm = TRUE)
)

## Question 6 ##

