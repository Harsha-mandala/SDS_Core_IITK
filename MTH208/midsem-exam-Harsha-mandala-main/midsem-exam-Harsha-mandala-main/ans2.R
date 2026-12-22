## paste all your code here for Problem 2 of the exam
library(imager)

#set your working directory

image1 = load.image("boat.jpeg")
dim(image1)
plot(image1)
col.mat = as.matrix(image1[1,1,1, ][1])
# calculate for 1 pixel
hue = matrix(0, nrow = dim(image1)[1], ncol = dim(image1)[2])
sat = matrix(0, nrow = dim(image1)[1], ncol = dim(image1)[2])
val = matrix(0, nrow = dim(image1)[1], ncol = dim(image1)[2])
for (i in dim(image1)[1])
{
  for (j in dim(image1)[2])
  {
    r = as.matrix(image1[i,j,1, ][1])
    g = as.matrix(image1[i,j,1, ][2])
    b = as.matrix(image1[i,j,1, ][3])
    val[i,j] = max(r,g,b)
    sat[i,j] = (val[i,j] - min(r,g,b))/val[i,j]
  }
}
hsv_convert <- function(img)
{
  hue = matrix(0, nrow = dim(img)[1], ncol = dim(img)[2])
  sat = matrix(0, nrow = dim(img)[1], ncol = dim(img)[2])
  val = matrix(0, nrow = dim(img)[1], ncol = dim(img)[2])
  for (i in dim(img)[1])
  {
    for (j in dim(img)[2])
    {
      r = as.matrix(img[i,j,1, ][1])
      g = as.matrix(img[i,j,1, ][2])
      b = as.matrix(img[i,j,1, ][3])
      val[i,j] = max(r,g,b)
      sat[i,j] = (val[i,j] - min(r,g,b))/val[i,j]
    }
  }
  par(mfrow = c(1,3))
  
}
