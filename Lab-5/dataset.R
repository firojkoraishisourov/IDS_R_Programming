mydata <- read.csv("C:/Users/shekh/Downloads/dataset.csv", header = TRUE, sep= ',')
mydata

mydata1 <- read.csv("C:/Users/shekh/Downloads/archive/Iris.csv", header = TRUE, sep= ',')
mydata1
mydata1[5:10,]
mydata1[,1:3]
mydata1$Species
dim(mydata1)

subset(mydata1,Species=="Iris-virginica")
subset(mydata1,PetalLengthCm >= 6)

#install packages
install.packages("dplyr")

library(dplyr)

filter(mydata1, PetalLengthCm >= 6)
distinct(mydata1)

mydata1 <- read.csv("C:/Users/shekh/Downloads/archive/Iris.csv", header = TRUE, sep= ',')
mydata1

distinct(mydata1)
