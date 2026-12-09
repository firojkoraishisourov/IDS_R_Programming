
marks <- 80

if(marks < 0 || marks > 100){
  print("Invalid marks")
}else if(marks >= 90){
  print("Grade: A+")
  print("Grade Point: 4.00")
}else if(marks >= 85){
  print("Grade: A")
  print("Grade Point: 3.75")
}else if(marks >= 80){
  print("Grade: B+")
  print("Grade Point: 3.50")
}else if(marks >= 75){
  print("Grade: B")
  print("Grade Point: 3.25")
}else if(marks >= 70){
  print("Grade: C+")
  print("Grade Point: 3.00")
}else if(marks >= 65){
  print("Grade: C")
  print("Grade Point: 2.75")
}else if(marks >= 60){
  print("Grade: D+")
  print("Grade Point: 2.50")
}else if(marks >= 50){
  print("Grade: D")
  print("Grade Point: 2.25")
}else{
  print("Grade: F")
  print("Grade Point: 0.00")
}


