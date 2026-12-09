mydata <- read.csv("C:/Users/shekh/Downloads/archive/Iris.csv", header = TRUE, sep= ',')
mydata

library(dplyr)

#add new column 
mydata1 <- mutate(mydata, SepalArea = SepalLengthCm  * SepalWidthCm )
mutate(mydata1, PetallArea = PetalLengthCm  * PetalWidthCm )

# drop all and create a new column
transmute(mydata, SepalArea = SepalLengthCm  * SepalWidthCm )

#descriptive statistics
head(mydata)
tail(mydata)

summary(mydata)
mode(mydata, SepalLengthCm)


# Extract the column as a numeric vector
sepal_vector <- pull(mydata, SepalLengthCm)

# Find the most frequent value
modes <- table(sepal_vector)
names(modes)[modes == max(modes)]

#annotating datasets 
mydata$Species <- factor(mydata$Species, levels = c("Iris-setosa","Iris-versicolor","Iris-virginica"),labels = c(1,2,3))
mydata

str(mydata)

s <- mydata$SepalLengthCm
sd(s)

mydata %>% summarise_if(is.numeric,sd)


#missing value in dataset
is.na(mydata)

colSums(is.na(mydata))

which(is.na(mydata$SepalLengthCm))

#discard instances
remove <- na.omit(mydata)
remove

is.na(remove)

