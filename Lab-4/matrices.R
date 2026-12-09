myMatrix <- matrix(1:20, nrow = 5, ncol = 4)
myMatrix

myMatrix[1,3]
myMatrix[1,]
myMatrix[,1]
myMatrix[1,c(2, 3)]

myMatrix1 <- matrix(1:20, nrow = 5, ncol = 4, byrow = TRUE)
myMatrix1

rnames <- c("R1", "R2", "R3", "R4", "R5")
cnames <- c("C1", "C2", "C3", "C4")

myMatrix2 <- matrix(1:20, nrow = 5, ncol = 4, byrow = TRUE, dimnames = list(rnames,cnames))
myMatrix2
