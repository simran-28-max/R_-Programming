employee<- data.frame(
    id=c(101,102,103,104),
    name=c("SIMRAN","EKTA","ISHA","KIRTI"),
    dept=c("IT","ADMIN","IT","IT"),
    salary=c(55000,50000,40000,45000)
    
)
install.packages("dplyr")
library(dplyr)
select(employee,name,dept)
filter(employee, salary>50000)
filter(employee, salary>=50000)
filter(employee, dept=="IT")
filter(employee, dept=="IT" | dept== "ADMIN")
filter(employee, dept=="ADMIN" & salary>=50000)
filter(employee, dept=="IT" | salary>=50000)
arrange(employee, salary)
arrange(employee, desc(salary))
employee<-mutate(employee, bonus=salary*2)
employee
employee<-mutate(employee, annual_salary= salary*12)
employee
mutate(employee, salary=ifelse (dept=="IT", salary*0.10, salary))
mutate(employee, pf=1400)
summarise(employee, total_salary=sum(salary))
summarise(employee, maximum_salary=max(salary))
summarise(employee, minimum_salary=min(salary))
summarise(employee, total_employee=n())


---------------------------------------------------------------------------------------------------------
employee%>%
group_by(dept)%>%
summarise(avg_salary=mean(salary))


employee%>%
group_by(dept)%>%
summarise(total_employee=n())

employee%>%
group_by(dept)%>%
summarise(
    total_employee=n(),
    maximum_salary=max(salary),
    minimum_salary=min(salary),
    avg_salary=mean(salary),
    total_salary=sum(salary)
)
distinct(employee,dept)
distinct(employee, name)
count(employee,name)
count(employee,dept)
count(employee, name,sort=TRUE)
count(employee, dept, sort=TRUE)
employee<-rename(employee, department=dept)
employee
employee<-rename(employee, annual_salary=salary)
employee
employee<-rename(employee, employee_name=name)
employee
slice(employee, 1)
slice(employee, c(1,2))
slice_tail(employee, n=1)
relocate(employee, annual_salary)
relocate(employee, .before=NULL)
relocate(employee, employee_name, .after=last_col())

employee<-employee%>%
mutate(
    salary_level=case_when(
        annual_salary >= 50000 ~ "High",
        annual_salary < 50000 ~ "Medium"
    )
)
employee
glimpse(employee)
pull(employee, id)
employee%>%
pull(id)
---------------------------------------------------------------------------------------------------------

student<-data.frame(
    id=c(101,102,103,104),
    name=c("simran","neha","isha","ekta"),
    dept=c("IT","IT","ADMIN","ACCOUNTS"),
    salary=c(55000,50000,60000,45000),
    pf=c(1500,1500,1500,1500)
)
library(dplyr)
student
student%>%
summarise(
    across(c(salary, pf), sum)
)
student%>%
mutate(
    across(c(salary,pf), ~ .x * 1.10)
)
student%>%
    mutate(
        salary_level=case_when(
            salary>=55000~"High",
            salary<55000~"Medium"
        )
    )
mutate(student, salary=ifelse(dept=="IT" | dept=="ADMIN", salary*2, salary))
student%>%
filter(
    if_any(c(salary, pf), ~ .x>5000)
)
student%>%
filter(
    if_all(c(salary, pf), ~ .x>5000)
)

-------------------------------------------------------------------------------------------------------------------
student<-data.frame(
    id=c(101,102,103,104),
    name=c("simran","neha","isha","ekta"),
    dept=c("IT","IT","ADMIN","ACCOUNTS"),
    salary=c(55000,50000,60000,45000),
    pf=c(1500,1500,1500,1500)
)
install.packages("tidyr")
library(tidyr)
student%>%
    pivot_longer(
    cols =c(salary, pf),
    names_to ="payment_type",
    values_to ="amount"
)
student<-mutate(student, bonus=salary*1.10)
student
student_long<-student%>%
    pivot_longer(
    cols= c(salary,pf,bonus),
    names_to= "payment_type",
    values_to="amount"
)
student_wide<-student_long%>%
    pivot_wider(
    names_from=payment_type,
    values_from=amount    
    )
student_wide   
------------------------------------------------------------------------------------------------------  
student<-data.frame(
    id=c(101,102,103,104),
    name=c("simran","neha","isha","ekta"),
    dept=c("IT","IT","ADMIN","ACCOUNTS"),
    salary=c(55000,50000,60000,45000),
    pf=c(1500,1500,1500,1500)
)
library(tidyr)
student
student_details<-student%>%
unite(
    "student_details",
    name,
    dept,
    sep="_"
)
student_details

library(tidyr)
student_details%>%
   separate(
    student_details,
    into=c("name", "dept"),
    sep="_"
   )
-------------------------------------------------------------------------------------------------------------------

student <- data.frame(
  id = c(101, 102, 103, 104, 104),
  name = c("Simran", "Neha", "Isha", "Ekta", "Ekta"),
  dept = c("IT", "IT", "ADMIN", "ACCOUNTS", "ACCOUNTS"),
  salary = c(55000, 50000, 60000, 45000, 45000)
)
student
duplicated(student)
sum(duplicated(student))
student_clean<-distinct(student)
student_clean
student_clean<-distinct(student, id, .keep=TRUE)
student_clean














