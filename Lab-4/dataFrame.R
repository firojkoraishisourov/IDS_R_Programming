studentID <- c(1,2,3)
studentName <- c("Sourov", "Rakib", "Rasel")
Dept <- c("CSE","CIVIL","ECE")

studentdata <- data.frame(studentID,studentName,Dept)
studentdata

cgpa <- c("3.80","3.50","2.90")
studentdata <- cbind(studentdata,cgpa)
studentdata

new_row <- list(studentID = 4, studentName = "Abir", Dept = "EEE", cgpa="2.50")
studentdata <- rbind(studentdata,new_row)
studentdata

studentdata [c("Dept", "cgpa")]
studentdata [,1]
