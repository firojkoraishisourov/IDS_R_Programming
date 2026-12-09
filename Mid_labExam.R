df <- read.csv("D:/Semester-10/Introduction to Data Science/iris.csv", header = TRUE, sep= ',')

dim(df)

str(df)

numeric_colums <- sapply(df, is.numeric)
names(df)[numeric_colums]

categorical_colums <- sapply(df, is.character)
names(df)[categorical_colums]

numeric_data <- df[, c("SepalLengthCm", "SepalWidthCm",
                       "PetalLengthCm", "PetalWidthCm")]

sapply(numeric_data, mean, na.rm = TRUE)
sapply(numeric_data, median, na.rm = TRUE)
sapply(numeric_data, sd, na.rm = TRUE)
sapply(numeric_data, range, na.rm = TRUE)

table(df$Species)

df_clean <- na.omit(df)
df_clean <- unique(df_clean)
head(df_clean)
dim(df_clean)
