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


#matrix
marks<-matrix(
    c(20,30,50,60,80,90),
    nrow=2,
    ncol=3
)
print(marks)
marks[1,2]
marks[2,3]
marks[1,3]<-85
print(marks)
marks<-rbind(marks, c(10,20,30))
print(marks)
marks<-cbind(marks, c(40,45,75))
print(marks)
marks[marks>50]
marks[marks<=55]

#dataframe

student<-data.frame(
    name=c("Simran", "Ekam", "Karan"),
    age=c(31,2,26),
    city=c("Sonipat", "Sonipat", "Delhi")
)
print(student)
student$name
student$name[1]
student$age
student$city[3]<-"Noida"
print(student)
student$subject<-c("Computer","Drawing","Physics")
print(student)
student[1,2]
student[,1]
student[,3]
student[2,]

marks<-matrix(
    c(10,20,30,40,50,60),
    nrow=2,
    byrow=TRUE
)
print(marks)

marks<-matrix(
    c(10,20,30,40,50,60),
    nrow=2,
    byrow=FALSE
)
print(marks)

A<-matrix(
    c(10,20,30,40),
    nrow=2,
    byrow=TRUE
)

B<-matrix(
    c(50,60,70,80),
    nrow=2,
    byrow=TRUE
)

A+B
A-B
A*B
A/B
A%*%B





A<-matrix(
    c(10,20,30,40),
    nrow=2,
    byrow=TRUE
)
print(A)
t(A)
dim(A)
nrow(A)
ncol(A)
length(A)
rowSums(A)
colSums(A)
rowMeans(A)
colMeans(A)
apply(A, 1, sum)
apply(A,2,sum)
diag(A)
diag(A)<-c(100,200)
print(A)
det(A)
solve(A)
help(determinant)


#dataframe

student<-data.frame(
    name=c("Simran","Karan"),
    age=c(31,26),
    marks=c(80,85),
    passed=c(TRUE,TRUE)
)
class(student)
student$city<-c("Sonipat","Noida")
print(student)
student[student$marks>80,]
student$city<-NULL
print(student)
names(student)
names(student)[4]<-"result"
print(student)
str(student)
summary(student)


student<-data.frame(
    name=c("karan","ekam","simran"),
    age=c(26,2,31)  
)
class(student)
student$city<-c("noida","sonipat","sonipat")
print(student)
names(student)
str(student)
summary(student)
names(student)[1]<-"student_name"
print(student)


employee<-data.frame(
    name=c("karan","simran","neha"),
    age=c(26,31,NA),
    dept=c("IT","IT","ADMIN"),
    city=c("noida",NA,"delhi"),
    salary=c(60000,50000,45000)
)
class(employee)
print(employee)
is.na(employee)
employee <-na.omit(employee)
print(employee)


customer<-data.frame(
    name=c("karan","simran"),
    city=c("noida","sonipat"),
    purchase=c(50000,45000)
)
class(customer)
subset(customer, purchase>45000)

customer1<-data.frame(
    name=c("simran","karan"),
    city=c("sonipat","delhi")
)
customer2<-data.frame(
    name=c("ekam"),
    city=c("sonipat")
)
total_customers<-rbind(customer1,customer2)
print(total_customers)
total_customers<-cbind(customer1,customer2)
print(total_customers)


employee1<-data.frame(
    ID=c(101,102,103),
    NAME=c("SIMRAN","NEHA","KARAN")
)
salary<-data.frame(
    ID=c(101,102,104),
    salary=c(55000,50000,60000)
)
merge(employee1,salary,by="ID")
merge(employee1,salary, by="ID", all=TRUE)
merge(employee1,salary,by="ID", all.x=TRUE)
merge(employee1,salary, by="ID", all.y=TRUE)

employee<-data.frame(
    name=c("karan","simran","neha"),
    age=c(26,31,NA),
    dept=c("IT","IT","ADMIN"),
    city=c("noida",NA,"delhi"),
    salary=c(60000,50000,45000)
)
write.csv(employee,"employee.csv",row.names=FALSE)
employee_data<-read.csv("employee.csv")
print(employee_data)