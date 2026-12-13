

#import dataset

setwd("D:/Semester-10/Introduction to Data Science/FINAL_LabExam")

df <- read.csv("StudentsPerformance.csv", header = TRUE, check.names = FALSE)

dim(df)




#Pearson's correlation

numeric_data <- df[, c("math score", "reading score", "writing score")]

cor(numeric_data, method = "pearson")

cor.test(df$`math score`, df$`reading score`, method = "pearson")

cor.test(df$`math score`, df$`writing score`, method = "pearson")

cor.test(df$`reading score`, df$`writing score`, method = "pearson")




#ANOVA 

math_score <- df$`math score`

parent_edu <- as.factor(df$`parental level of education`)

race <- as.factor(df$`race/ethnicity`)


anova_result <- aov(math_score ~ parent_edu)

summary(anova_result)

TukeyHSD(anova_result)



anova_result2 <- aov(math_score ~ race)

summary(anova_result2)

TukeyHSD(anova_result2)




#Chi-squared

table_data <- table(df$gender, df$`test preparation course`)

table_data

chisq.test(table_data)

chisq.test(table_data)$expected




table_data2 <- table(df$lunch, df$`race/ethnicity`)

table_data2

chisq.test(table_data2)

chisq.test(table_data2)$expected




#Mutual-Information
# install.packages("infotheo")

library(infotheo)

numeric_data <- df[, c("math score", "reading score", "writing score")]

discrete_data <- discretize(numeric_data, disc = "equalfreq", nbins = 5)

categorical_data <- c("gender", "race/ethnicity",
                      "parental level of education", "lunch",
                      "test preparation course")

score_data <- c("math score", "reading score", "writing score")

mi_result <- data.frame()

for (score in score_data) {
  for (category in categorical_data) {
    
    mi_value <- mutinformation(
      as.factor(discrete_data[[score]]),
      as.factor(df[[category]])
    )
    
    mi_result <- rbind(mi_result, data.frame(
      Score = score,
      Category = category,
      Mutual_Information = mi_value
    ))
  }
}

mi_result <- mi_result[order(-mi_result$Mutual_Information), ]

mi_result
