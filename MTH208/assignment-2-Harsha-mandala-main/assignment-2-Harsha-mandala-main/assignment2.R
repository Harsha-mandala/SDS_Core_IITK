## paste your function below 
## make sure to paste ONLY your function
## and no other line of code!
### Assignment 2 ###
library(imager)
pic <- load.image("campus.jpeg") # any random pic chosen by me
# img = imager image
# bright = positive or negative number indicating "m"
change_brightness <- function(img, bright)
{
  col.mat = as.array(img[ , ,1,3])
  dims = dim(col.mat)
  change.mat = matrix(0, dim = dims)
  for(i in 1:dim(change.mat)[1])
  {
    for(j in 1:dim(change.mat)[2])
    {
      change.mat[i,j] = col.mat[i,j,1, ] + c(bright, bright, bright)
    }
  }
  
  changed_img <- as.cimg(change.mat) # make sure to return imager image object
  return(changed_img)
}

change_brightness(pic, bright = .4)
plot(changed_img)
