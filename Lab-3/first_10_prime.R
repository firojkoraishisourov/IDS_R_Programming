n <- 2
count <- 0

while(count < 10){
  i <- 2
  prime <- TRUE
  
  while(i < n){
    if(n %% i == 0){
      prime <- FALSE
      break
    }
    i <- i+1
  }
  if(prime == TRUE){
    print(n)
    count <- count + 1
  }
  n <- n + 1
}