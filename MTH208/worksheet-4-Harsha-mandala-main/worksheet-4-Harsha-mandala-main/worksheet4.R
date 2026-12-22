#uploading images
#bring imager
library(imager)

#set working directory
doggy = load.image("dog.jpeg")
dim(doggy)
plot(doggy)
class(doggy)
doggy[220, 1, 1, ]
doggy[500, 1, 1, ]

graydog = grayscale(doggy)
dim(graydog)
plot(graydog)

gray.matrix = as.matrix(graydog[ , ,1,1])
dim(gray.matrix)

colour.matrix = as.array(doggy[ , ,1, ])
dim(colour.matrix)

# Vertical cropping
cropped.mat <- colour.matrix[1:300, , ]
crop.dog <- as.cimg(cropped.mat)
plot(crop.dog)

#question 1
dis = matrix(0, nrow = dim(colour.matrix)[1], ncol = dim(colour.matrix)[2])
for(i in 1:dim(dis)[1])
{
  for(j in 1:dim(dis)[2])
  {
    dis[i,j] = norm(colour.matrix[i, j, ] - c(0, 1, 0), "2")
  }
}
ans = min(dis)
pixellocation = which(dis == min(dis), arr.ind = TRUE)
plot(doggy)
points(x = pixellocation[1], y = pixellocation[2], col = "red", )

#question 4
dis = matrix(0, nrow = dim(colour.matrix)[1], ncol = dim(colour.matrix)[2])
for(i in 1:dim(dis)[1])
{
  for(j in 1:dim(dis)[2])
  {
    dis[i,j] = norm(colour.matrix[i, j, ] - c(0, 1, 0), "2")
  }
}


