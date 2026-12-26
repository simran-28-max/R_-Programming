a<-10
b<-0
result<- try(a/b)
print(result)
print("Program completed")


print(10+5)
print("hello"+10)
print(10+20)


a<-0
b<-10
result<-a/b
print(result)

a<-10
b<-0
result<-a/b
print(result)
print("Hello! world")


a<-10
b<-0
result<-try(a/b)
print(result)
print("Hello! world")

a<-10
b<-"Hello"
result<- a + b
print(result)
print("Hello")

a<-10
b<-"Hello"
result<- try(a + b)
print(result)
print("Hello")


a<-10
b<-"hello"
my_function<-function(){
    result<-try(a+b)
    print(result)
    print("Hello")
}
my_function()

a<-10
b<-"hello"
my_function<-function(){
    result<-a+b
    print(result)
    print("Hello")
}
my_function()

#trycatch

a<-10
b<-"hello"
result<-tryCatch(
    {
        a+b
    },
    error=function(e){
        print("something went wrong")
    }
)
print(result)
print("hello")

a<-10
b<-20
result<-tryCatch({
a+b
 },   
 
  error=function(e){
    print("something went wrong")
  },
   finally={
    print("calculation completed")
   }
)
print(result)


a<-50
b<-20
addition<-a+c
print(addition)


a<-"simran"
b<-100
calculation<-function(){
    result<-a+b
    print(result)
}
calculation()

calculation<-function(){
    a<-10
    b<-20
    
    browser()
    result<-a*b
    print(result)
}
calculation()



---------------------------------------------------------------
#error handling

a<-10
b<-20
result<-tryCatch({
    a+b
},
  error=function(e){
    print("All ok")
  },
   
  finally={
    print("Program Done")
  }
)
print(result)

------------------------------------------------------------------

salary<--50000
if(salary<0){
    warning("salary can not be negative")
}
print("Program Completed")