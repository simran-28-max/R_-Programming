employee<-c("neha","pooja","jyoti","ekta")
salary<-c(25000,NA,30000,NA)
is.na(salary)
sum(is.na(salary))
na.omit(salary)


employee<-c("neha","pooja","jyoti","ekta")
salary<-c(25000,NA,30000,NA) 
employee.data<-data.frame(
    employee=employee,
    salary=salary
)
employee.data
is.na(employee.data$salary)
sum(is.na(employee.data$salary))
employee.data<-na.omit(employee.data)
employee.data
clean.data<-na.omit(employee.data)
employee.data


-----------------------------------------------------------------------------
#data import

employee<-c("neha","pooja","jyoti","ekta")
salary<-c(25000,NA,30000,NA) 
employee.data<-data.frame(
    employee=employee,
    salary=salary
)
employee.data
write.csv(employee.data, "employees.csv", row.names=FALSE)
new.data<-read.csv("employees.csv")
new.data
is.na(new.data$salary)
sum(is.na(new.data$salary))
new.data<-na.omit(new.data)
new.data
new.data<-read.csv("employees.csv")
new.data
clean.data<-na.omit(new.data)
clean.data
high_salary<-subset(new.data, salary>20000)
high_salary



name<-c("simran","karan")
marks<-c(85,80)
student_record<-data.frame(
    name=name,
    marks=marks
)
student_record
write.csv(student_record, "student.csv", row.names=FALSE)
students<-read.csv("student.csv")
students
--------------------------------------------------------------------------------------------------
employee<-data.frame(
    id=c(101,102,103),
    name=c("simran","neha","pooja"),
    dept=c("IT","ADMIN","ACCOUINTS")
)
employee

library(jsonlite)
write_json(employee, "employee.json", preety=TRUE)
file.exists("employee.json")
employee_new<-fromJSON("employee.json")
employee_new
employee_new$name



student<- data.frame(
    id=c(101,102,103),
    name=c("simran","pooja","jyoti"),
    age=c(31,30,32),
    dept=c("IT","IT","ADMIN")
)
student
library(jsonlite)
write_json(student, "student.json", preety=TRUE)
file.exists("student.json")
student_record<-fromJSON("student.json")
student_record
student_record$age
student_record$dept