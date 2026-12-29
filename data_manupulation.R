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