marks<-85
if(marks>85){
  print("Pass")
} else{
  print("Fail")
}    


age<-22
if(age>=18){
    print("You are eligible to vote")
}   else{
    print("You are not eligible to vote")
}

marks<-75
if(marks>=80){
    print("Excellent")
}  else if (marks>=60) {
   print("Good")
}  else if (marks==40) {
   print("Pass")
}  else{
   print("Fail")
}


age<-27
voter_id<-FALSE
if(age>=18){
    if(voter_id==TRUE){
        print("Eligible to vote")
    }   else{
        print("Voter ID required")
    }    
}   else{
    print("You are not eligible to vote")
}

#FOR LOOP
for(i in 1:20){
    print(i)
}