#vector
#for numerical values
marks<- c(50,45,60)
print(marks)
marks[1]
marks[3]
marks[2]<-65
print(marks)
marks<-c(marks, 55)
print(marks)
marks[c(1,3)]
marks<- marks+5
print(marks)
marks[marks>55]
sum(marks)
mean(marks)
min(marks)
max(marks)
length(marks)
sort(marks)
sort(marks, decreasing=TRUE)
80 %in% marks
55%in% marks
numbers<- seq(1,20, by=3)
print(numbers)
numbers<-rep(5, times=20)
print(numbers)
which(marks==65)




#list
student<-list(
    name="Simran",
    age=31,
    city="Sonipat",
    passed=TRUE

)
print(student)
student$name
student$passed
student$marks<-80
print(student)
student$name<-"Simran Kaur"
print(student)