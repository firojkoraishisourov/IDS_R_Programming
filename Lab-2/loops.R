#while_loop
i <- 1
while(i < 6){
  print(i)
  i <- i + 1
}

#while_loop with break
i <- 1
while(i < 6){
  print(i)
  i <- i +1
  if(i == 4){
    break
  }
}

#while_loop with next
i <- 0
while(i < 6){
  i <- i +1
  if(i == 3){
    next
  }
  print(i)
}

#for_loop
for( x in 1:10){
  print(x)
}

for (i in seq(from = 1, to = 10, by = 2)) {
  print(i)
}
