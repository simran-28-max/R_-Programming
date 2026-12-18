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


for(i in 2:45){
    print(i)

}
###########

num<-2
while(num<=10){
    print(num)
    num<-num+2
}


marks<-50
while(marks<60){
    print(marks)
    marks<-marks+1
}

num<-2
while(num<=10){
    print(num)
    num<-num+2
}

num<-5
while(num<=25){
    print(num)
    num<-num+5
}

num<-10
while(num<=50){
    print(num)
    num<-num+10
}

##repeat loop

for(i in 1:10){
    if(i==3){
        break
    }
    print(i)
}

num<-1

repeat{
    print(num)
    num<-num+1
    if (num>5){
        break
    }
}

num<-10
repeat{
  print(num)
  num<- num+5

  if(num>100){
    break
 }
}


####funtions(buil-in)

marks<-c(40,45,55,60)
sum(marks)
mean(marks)
max(marks)
min(marks)
length(marks)

##user-defind function

add_numbers<-function(){
    a<-10
    b<-50
    result<-a+b
    print(result)
}
add_numbers()


maths<-function(){
    a<-50
    b<-60
    c<-90
    d<-150
    result<-a*b+c*d
    print(result)
}
maths()

employee_salary<-function(salary,bonus,incentive){
    total_salary=salary+bonus+incentive
    print(total_salary)
}
employee_salary(50000,2500,5000)
employee_salary(55000,2500,5500)
employee_salary(45000,2500,4000)
employee_salary(65000,2500,0)

add_numbers<-function(x,y){
    result<-x+y
    return(result)
}
addition<-add_numbers(45,57)
final_result<-addition*7
print(final_result)

sales<-function(profit,loss){
    total_sale<-profit-loss
    return(total_sale)
}
new_sale<-sales(5000,1500)
final_sale<-new_sale*2
print(final_sale)


employee_salary<-function(salary, bonus = 5000){
    total_salary<-salary + bonus
    return(total_salary)
}
new_salary<-employee_salary(50000)
final_salary<-new_salary + 3000
print(final_salary)


employee<-function(salary, bonus = 5000){
    total_salary<-salary+bonus
    print(total_salary)
}
employee(50000)
employee(55000,3000)

employee<-function(salary,bonus,incentive){
    total_salary<-salary+bonus+incentive
    return(total_salary)
}
employee(salary=55000, bonus=5000, incentive=2000)


employee_details<-function(salary,bonus){
    Annual_salary<-salary*12
    Total_income<-salary+bonus
    return(list(
        Annual_salary=Annual_salary,
        Total_income=Total_income,
        bonus=bonus
    ))    
}
result<-employee_details(35000,5000)
print(result)



name<-"Simran"#global variable
employee_details<-function(){
    age<-31#local variable 
    print(name)
    print(age)
}
employee_details()

salary<-30000
accounts<-function(){
    bonus<-5500
    total_salary<-salary+bonus
    return(total_salary)
}
accounts()

name<-"Simran"
student_details<-function(){
    age<-31
    city<-"Sonipat"
    return(list(
        name=name,
        age=age,
        city=city
    ))
}
student_details()

marks<-matrix(c(20,30,50,40),nrow=2)
print(marks)
apply(marks,1,max)
apply(marks,2,sum)

employee<-list(
    name=c("karan","simran"),
    salary=c(55000,50000)
)
class(employee)
employee$name[1]
employee$name
employee$name[[2]]
lapply(employee,max)
lapply(employee,length)
lapply(employee,min)
sapply(employee["salary"],max)
max(employee$salary)

marks<-c(50,55,60)
sapply(marks,function(x){
    x+5
})


employee<-list(
    salary=c(20000,25000),
    bonus=c(5000,5500)
)
sapply(employee,function(x){
    x*2
})

employee<-list(
    name=c("karan","simran"),
    salary=c(50000,40000),
    bonus=c(5000,4500)
)
sapply(employee,function(x){
    if(is.numeric(x)){
        x*2
    } else{
        toupper(x)
    }
})

salary_sheet<-list(
    employee_name=c("simran","karan"),
    salary=c(50000,60000),
    deduction=c(2500,2000),
    bonus=c(3000,3500)
)

Map(function(a,b,c){
    a-b+c

},
salary_sheet$salary,
salary_sheet$deduction,
salary_sheet$bonus
)