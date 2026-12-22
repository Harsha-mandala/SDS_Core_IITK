# Changing brightness

# Here is a long code. Both are right
my_change_brightness <- function(img, bright = .2)
{
	## convert to array for fast processing
	mat <- as.array(img[ , , 1, ])
	dims <- dim(mat)


	for(i in 1:dim(mat)[1])
	{
		for(j in 1:dim(mat)[2])
		{
			for(k in 1:dim(mat)[3])
			{
				mat[i,j, k] <- min(max(mat[i,j,k] + bright, 0), 1)
			}
			
		}
	}

    changed_img <- as.cimg(mat)  # make sure to return imager image object
    return(changed_img)
}

# Here is a short code
# pmin, pmax find element-wise min and max
my_change_brightness <- function(img, bright = .2)
{
	## convert to array for fast processing
	mat <- as.array(img[ , , 1, ])
	mat <- pmin(pmax(mat + bright, 0), 1)

    changed_img <- as.cimg(mat)  # make sure to return imager image object
    return(changed_img)
}
