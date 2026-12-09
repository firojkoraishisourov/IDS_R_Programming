a <- 80
b <- 50

if(a < b){
  print("a is greater than b")
}else{
  print("a is not greater than b")
}

if(b > a){
  print("b is greater than a")
}else if( a == b){
  print("a and b are equal")
}else{
  print("a is greater than b")
}

score <- 0.6

outcome <- ifelse (score > 0.5, "Passed", "Failed")
print(outcome)


switch(2,"red","green","blue")
