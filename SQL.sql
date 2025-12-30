create database cybrom;
create database class;
use cybrom;
create table student(roll int, name varchar(10), per int);
desc student;
alter table student add address varchar(20);
desc student;
alter table student drop per;
desc student;
alter table student modify name varchar(20);
desc student;
drop table student; 
desc student;

use cybrom;
create table c100(c_id int, c_name varchar(10), c_add varchar(10), c_number int);
desc c100;
insert into c100 values(101,'amit','a-1',100000);
select * from c100;
insert into c100 values(102,'dhruv','a-2',187382);
insert into c100 values(103,'ishaan','a-3',735873);
select * from c100;
select c_id from c100;
select c_id,c_number from c100;



   -- find the c_id of amit

select c_id from c100 where c_name='dhruv';
set sql_safe_updates=0;
delete from c100 where c_id=101;
select * from c100;
use cybrom;
set sql_safe_updates=0;
update c100 set c_number=100;
select * from c100;

-- update the c_number 500 to amit
update c100 set c_number=500 where c_name='amit';
select * from c100;

truncate table c100;

select * from c100;

use cybrom;
create table customer1(id int, name varchar(10),age int, address varchar(10), salary int);
desc customer1;
insert into customer1 values(1,'Ramesh',32,'ahmedabad',2000);
select * from customer1;
insert into customer1 values(2,'Khilan',25,'Delhi',1500);
insert into customer1 values(3,'Kaushik',23,'Kota',2000);
insert into customer1 values(4,'Chaitali',25,'Mumbai',6500);
insert into customer1 values(5,'Hardik',27,'Bhopal',8500);
insert into customer1 values(6,'Komal',22,'Hyderabad',4500);
insert into customer1 values(7,'Muffy',22,'Indore',10000);
select * from customer1;
select * from customer;

-- find the information of customer 
-- find the name of customer whose id is 6
-- find the information of customer whose salary is greater than 5000
-- find the address of all customer whose age less thanm 30
-- find the name of customer whose age 25 and he located in delhi

select name from customer1 where id=6;
select * from customer1 where salary>5000;
select address from customer1 where age<30;
select name from customer1 where age=25 and address='delhi';
select name from customer1 where age=25 or address='delhi';
desc customer1;

-- find the name of customer whose name start with k
select name from customer1 where name like 'k%';
select name from customer1 where name like '%k';

-- find the name of customer whose second letter is a
select name from customer1 where name like '_a%';
select name from customer1 where name like '__r%';
select name from customer1 where name like '_';
select name from customer1 where name like '__r';
select name from customer1 where name like 'a%r';

use cybrom;
create table python(name varchar(20),age varchar(20),address varchar(15), class varchar(15));
desc python;
select * from python;

use cybrom;
create table emp(id int,ename varchar(20),salary int,dept varchar(20));
desc emp;
insert into emp values(01,'abc',10000,'sales');
insert into emp values(02,'xyz',20000,'sales');
insert into emp values(03,'bcd',15000,'hr');
insert into emp values(04,'efg',16000,'hr');
insert into emp values(05,'hig',17000,'hr');
insert into emp values(06,'jkg',18000,'marketing');
select * from emp;
-- find the maximum salary is employee
select max(salary) from emp;
select min(salary) from emp;
select count(salary) from emp;
select sum(salary) from emp;
select avg(salary) from emp;
-- find the maximum salary of sales department
select max(salary) from emp where dept='sales';
-- find the maximum salary of each department
select max(salary) from emp group by dept;

use cybrom;
select * from python;

use cybrom;
create table product(product_id int,product_name varchar(20),price int,category varchar(20));
desc product;
insert into product values(1,'laptop',999,'electronics');
insert into product values(2,'desk chair',149,'furniture');
insert into product values(3,'smart phone',599,'electronics');
insert into product values(4,'note book',2,'stationary');
insert into product values(5,'headphones',89,'electronics');
insert into product values(6,'coffee maker',49,'applianeces');
insert into product values(7,'standing desk',249,'furniture');
insert into product values(8,'tablet',399,'electronics');
insert into product values(9,'mouse',19,'electronics');
insert into product values(10,'water bottle',12,'stationary');
select * from product;

-- write the query to find maximum prize of prodect
select max(price) from product;
-- display the  product price in ascendeing order
select price from product order by price;     -- ascending
select price from product order by  price desc;  -- descending

-- find the name of product which belong to electronics category
select product_name from product where category = electronics;
-- find the minimum price of each product of category
select min(price) from product group by category;
select min(price),category from product group by category;

-- find the name of all product whose name start with letter l
select product_name from product where product_name like 'l%';

-- find the price of all product who belong to electronics and appliances category
select price,product_name from product where category='electronics' or 'appliances';

-- Display the infor,mation of product who belong to applaiances
select * from product where category= 'appliances';

-- display the information of five products
select * from product limit 5;   -- limit
select * from product limit 5 offset 3;

use cybrom;
create table works(employee_id int,company_name varchar(20),salary int);
insert into works values(1,'techcorp',75000);
insert into works values(2,'innovateltd',62000);
insert into works values(3,'healthplus',54000);
insert into works values(4,'eduworl',48000);
insert into works values(5,'greentech',68000);
insert into works values(6,'innovateltd',66000);
insert into works values(7,'healthplus',50000);
insert into works values(8,'techcorp',80000);
insert into works values(9,'eduworks',51000);
insert into works values(10,'greentech',72000);
select * from works;
select * from customer;

-- find the information of company who belong to eduworks or healthplus
select * from works where company_name='eduworks' or company_name='healthplus';
select * from works where company_name in('eduworks','healthplus');

-- find the info of company who do not belong to eduworks or healthplus
select * from works where company_name not in('eduworks','healthplus','innovateltd');

-- find the number of employee who works in healthplus.
select count(*) from works where company_name='healthplus';    -- for count
select count(*) as numberofemp from works where company_name='healthplus';

-- find the number of emp in each company
select count(*) from works group by company_name;
select count(*),company_name from works group by company_name;

-- find the emp id of employee whose salary greater than 50000 and less than 70000k
select employee_id from works where salary>50000 and salary<70000; 

use cybrom;
select * from python;
select * from product;

-- find the maximum price  of product belong to category who have atleast 3 product
select max(price),category from product group by category having count(*)>=3;   -- use having in presence of group by

-- find the information of product whose category name start with a
select * from product where category like 'a%';

-- slect the maximum price of each product 
select max(price),category from product group by category;

-- find the name of most expensive product
select product_name,price from product order by  price desc limit 1;  
select product_name,price from product where price = (select max(price) from product);     --  inner query

use cybrom;
select * from customer1;

rename table customer1 to customer ;
desc customer;

select category from product;
select distinct category from product;    -- unique name find no repeat name
select 5+2;

-- find the information of product whose price between 200 to 600
select * from product where price <600 and price>200 ;
select * from product where price between 200 and 600;

-- find the information of all customer whose salary is greater than the salary of any customer whose age is 23
select * from customer;
select * from customer where salary>(select salary from customer where age = 23);
select * from customer where salary>any(select salary from customer where age = 32);  -- any is used in sub query
select * from customer where salary>some(select salary from customer where age = 32);  -- here also use some in place of any

 
use cybrom;
create table orders(order_id int,customer_id varchar(20),order_date varchar(20));
desc orders;
insert into orders values(101,'c-1',01/02/2000);
insert into orders values(102,'q-1',01/02/2001);
insert into orders values(103,'e-1',02/02/2002);
insert into orders values(104,'f-1',03/03/2002);
select * from orders;

create table orders(order_id int,customer_id varchar(20),order_date varchar(20));
desc orders;
insert into orders values(101,'c-1','01/02/2000');
insert into orders values(102,'q-1','01/02/2001');
insert into orders values(103,'e-1','02/02/2002');
insert into orders values(104,'f-1','03/03/2002');
select * from orders;


create table customers(customer_id int,customer_name varchar(20),country varchar(20));
desc orders;
insert into orders values(c-1,'abc','india');
insert into orders values(q-1,'xyz','us');
insert into orders values(103,'e-1','02/02/2002');
insert into orders values(104,'f-1','03/03/2002');
select * from orders;
drop table customers;


create table customers(customer_id varchar(20),customer_name varchar(20),country varchar(20));
desc orders;
insert into customers values('c-1','abc','india');
insert into customers values('q-1','xyz','us');
insert into customers values('e-1','dxy','japan');
insert into customers values('f-1','lmn','uk');
select * from customers;



select order_id from orders where customer_id=(select customer_id from customers where country='india');

select c_id from orders1 inner join customers2 on orders1.order_id=customers2.c_id;
use cybrom;
create table student(surname varchar(25),subject varchar(20));
desc student;
insert into student values('A','cs');
insert into student values('B','ec');
insert into student values('C','ex');
insert into student values('D','cs');
select * from student;
create table faculty (subject varchar(20),f_name varchar(20));
desc faculty;
insert into faculty values('ai','x');
insert into faculty values('cs','y');
insert into faculty values('ec','z');
insert into faculty values('cps','w');
select * from faculty;
select * from student inner join faculty on student.subject=faculty.subject;
select * from student left join faculty on student.subject=faculty.subject;
select * from student right join faculty on student.subject=faculty.subject;
select * from product;
select * from customer;
select * from works;
select * from works cross join product;
select * from works,product;
select * from works,product,customer;

create table customera(c_id int,c_name varchar(20),city varchar(20));
desc customera;
insert into customera values(1,'a','bpl');
insert into customera values(2,'b','ind');
insert into customera values(3,'c','bpl');

select a.c_id,a.city from customera a,customera b where a.c_id<>b.c_id and a.city=b.city;  -- self join

use cybrom;

create table persons(id int not null, addr varchar(25) not null, age int);
desc persons;
insert into persons values(1,'a1',20);
insert into persons values(2,'indore',null);
select * from persons;
insert into persons values(3,null,25);

-- unique constraints

create table p2(id int not null,name varchar(20),age int,unique(age));
desc p2;
insert into p2 values(1,'ajay',20);
insert into p2 values(2,'ajay',30);
insert into p2 values(3,'anay',20);
insert into p2 values(3,'anay',null);
insert into p2 values(4,'as',null);


create table p3(id int,age int,primary key (id));
desc p3;
insert into p3 values(1,null);
insert into p3 values(2,20);
insert into p3 values(2,40);
insert into p3 values(null,40);
select * from p3;

select * from persons;
alter table persons modify age int not null;
alter table persons add addr varchar(20);
alter table persons add salary int;
desc persons;
select * from persons;
 create table p100(id int not null,age int);
 desc p100;
 alter table p100 modify age int not null;
  alter table p100 drop age ;
  
alter table p100 modify id int null;
desc p100;

create table p101(id int,age int,constraint ul unique(id));
desc p101;
insert into p101 values(1,23);
insert into p101 values(2,34);
select * from p101;
alter table p101 drop index ul;
select * from p101;
desc p101;

alter table p3 drop primary key;
desc p3;

-- foreign key
create table dept100(d_id int primary key,d_name varchar(20));   -- parent
desc dept100;

create table emp100(e_id int primary key,e_name varchar(20),d_id int,foreign key(d_id) references dept100(d_id));   -- child table
desc emp100;

insert into dept100 values(1,'hr');
insert into dept100 values(2,'sales');
insert into dept100 values(3,'marketing');
insert into dept100 values(4,'faculty');
select * from dept100;

insert into emp100 values(101,'a',1);
insert into emp100 values(102,'b',2);
insert into emp100 values(103,'c',3);
insert into emp100 values(104,'d',3);
select * from emp100;

insert into emp100 values(105,'e',4);
insert into dept100 values(5,'class');

delete from emp100 where d_id=1;
delete from dept100 where d_id=1;
delete from dept100 where d_id=2;

create table emp100(e_id int primary key,e_name varchar(25),d_id int,foreign key(d_id) references dept100(d_id));
desc emp100;
insert into emp100 values(101,'a',1);
insert into emp100 values(102,'b',2);
insert into emp100 values(103,'c',3);
insert into emp100 values(104,'d',4);
select * from emp100;
insert into emp100 values (105,'e',4);
insert into dept100 values (5,'class');
delete from emp100 where d_id=1;
delete from dept100 where d_id=1;
delete from dept100 where d_id=2;

-- 27-10-25  (--check constraint )
create table p4(id int not null,age int,check(age>=18));
desc P4;
insert into p4 values(1,20);
insert into p4 values(2,16);
select * from p4;

create table persons100(id int not null,lastname varchar(200) not null,firstname varchar(255),
age int,city varchar(200),constraint  c1 check(age>=18 and city='surat'));
desc persons100;
insert into persons100 values(10,'kumar','abhishek',22,'surat');
select * from persons100;

-- Defult constraint
create table p5(id int not null,age int,city varchar(20) default 'bhopal');
desc p5;
insert into p5 values(1,20,'bhopal');
insert into p5 values(1,20,'bhopali');
insert into p5 values(1,20,default);
select * from p5;

create table orders1000(id int not null, orderdate datetime default current_timestamp());
desc orders1000;
insert into orders1000 values(1,default);
select * from orders1000;

-- 28-10-25
use cybrom;
select * from employees; 
desc employees;
-- Find the maximum salary is employees
select max(salary) from employees;  -- (Maximum)
select min(salary) from employees;  -- (Minimum)
select count(salary) from employees;    
select sum(salary) from employees;
select avg(salary) from employees;

-- 29-10-25

-- 30-10-25
-- write a sql queary to the find the salaries of all employees
select salary from employees;

-- write a sql queary to find the unique designations of the employess
select distinct job_id from employees;

-- write a sql query to list the employees' name, increased their salary by 15%
select first_name, salary+ salary* 0.15  from employees;

-- find the highest salary of each department
select max(salary) from employees group by department_id;

-- find the first name of each department who got maximum salary
select first_name, department, salary from employees where salary in (select max(salary)
group by department_id);

-- 03-11-25 (view)
create table customer(c_name varchar(20),c_add varchar(20),salary int);
desc customer;
insert into customer values('amit','a-1',10000);
insert into customer values('ankit','a-2',20000);
insert into customer values('anas','a-3',50000);
insert into customer values('anil','a-4',60000);
select * from customer;
create view c1 as 
select c_name, c_add from customer;
select * from c1;
create view c2 as select salary from customer;
insert into c2 values (70000);
select * from customer;
select * from c1;
delete c_name from c1;
delete from c1 where c_add ='a-2';
alter table c1 add pay int;
drop view c2;
select * from c2;

-- sql index--
create index i1 on customer (c_name);
desc customer;
show indexes from customer;

-- sequence--
create table p200(id int not null auto_increment,lname varchar(255) not null,age int, primary key (id));
desc p200;
insert into p200 (lname,age)values('a',50);
insert into p200 (lname,age)values('b',40);
select * from p200;

-- 05-11-25--  windows function 
create table student2000(student_number int, student_name varchar(30),subject varchar(20),marks int);
desc student2000;
insert into student2000 values(1,"tom","cs",90);
insert into student2000 values(2,"sofia",'ec',80);
insert into student2000 values(3,"john",'cs',80);
insert into student2000 values(4,"rob",'cs',70);
insert into student2000 values(5,"tomi","ex",80);
insert into student2000 values(6,"tome","ex",90);
insert into student2000 values(7,"tome","ex",90);
select * from student2000;
select sum(marks) from student2000;
select subject,max(marks) from student2000 group by subject;
select * ,sum (marks) from student2000 group by subject;
select * ,sum(marks) over() from student2000;
select * ,sum(marks) over(partition by subject) from student2000;
select * ,max(marks) over(partition by subject) from student2000;
select * ,max(marks) over(order by marks) from student2000;

select *, first_value(marks) over (partition by subject) as "first val" from student2000;
select *, last_value(marks) over (partition by subject) as "last val" from student2000;
select *, nth_value(marks,2) over (partition by subject) as "second__val" from student2000;
select subject,row_number() over()from student2000;
select subject,row_number() over(partition by subject)from student2000;
select * from student2000;
-- 06-11-25

create table shubham100(e_id int,e_salary int,e_name varchar(20));
desc shubham100;
insert into shubham100 values(22,5000,'abhishek');
insert into shubham100 values(25,1000,'shivam');
insert into shubham100 values(50,6000,'ankit');
insert into shubham100 values(99,8000,'aman');
select * from shubham100;

use cybrom;
desc p2;

use cybrom;
with customer_age as(select * from customer where age>=25)select * from customer_age;
select * from customer_age;
with cte1 as (select max(salary) from customer) select * from customer where salary=(select * from cte1);
with cte2 as (select * from customer where address="kota"),cte3 as (select * from customer where address="mumbai") select * from cte2 union select * from cte3;

create table e1(id int ,name varchar(20),salary int);
desc e1;
insert into e1 values(1,'a',10000);
insert into e1 values(2,'b',20000);
insert into e1 values(3,'c',30000);
select * from e1;

create table e2(id1 int ,name1 varchar(20),salary1 int);
desc e2;
insert into e2 values(2,'b',20000);
insert into e2 values(2,'b',20000);
insert into e2 values(4,'d',50000);
select * from e2;

use cybrom;
select e1.id,e2.name1 from e1 left join e2 on e1.id=e2.id1;
select e1.id,e2.name1 from e1 left join e2 on e1.id=e2.id1;



-- trigger concept

create table emp2(name varchar(10) not null,working_hours int);
insert into emp2 values ('robin',12),('warner',10),('peter',13),('marco',14),('brayden',22),('antonio',11);
select * from emp2;

delimiter //
create trigger t3
before insert on emp2 for each row
begin
if new.working_hours<10 then set new.working_hours=5;
end if;
end //
delimiter ;
insert into emp2 values ('robin',120);
insert into emp2 values ('robin',0);
select * from emp2;

use cybrom;
create table sales1(id int,product varchar(10),quantity int);
desc sales1;

insert into sales1(product,quantity,id) values('maruti',110,2020),('avenger',120,2021),('honda',150,2022),('apache',150,2023);
select * from sales1;

delimiter //
create trigger before_update_salesinfo
before update
on sales1 for each row
begin
declare error_msg varchar(255);
set error_msg =('the new quantity cannot be greater than 2 times the current quantity');
if new.quantity > old.quantity * 2 then
signal sqlstate '45000'
set message_text = error_msg;
end if;
end //

delimiter ;
set sql_safe_updates=0;
update sales1 set quantity =125 where id=2020;
select * from sales1;
update sales1 set quantity =600 where id=2020;
update sales1 set quantity =200 where id=2023;
update sales1 set quantity =500 where id=2023;
select * from sales1;

delimiter //
create trigger upd_check before update on sales1
for each row
begin
if new.quantity<0 then
set new.quantity = 0;
elseif new.quantity>100 then
set new.quantity = 100;
end if;
end //

delimiter ;
show triggers;

-- mysql after insert trigger --

create table members( id int auto_increment,name varchar(100) not null,email varchar(255),birthdate date,primary key (id));
desc members;

create table reminders(id int auto_increment, memberid int,message varchar(255) not null,primary key (id,memberid));
desc reminders;

delimiter //
create trigger t44
after insert on members for each row
begin
if new.birthdate is null then
insert into reminders(memberid,message)
values(new.id,concat('hi',new.name,'please update your date of birth'));
end if;
end //

delimiter ;

insert into members(name,email,birthdate) values ('john','john.doe@example.com',null),('mary','mary@example.com','2000-01-01');
select * from members;

select * from reminders;
insert into members(name,email,birthdate) values ('aman','aman@example.com',null);
select * from members;

use cybrom;
create table emp101(id int, name varchar(20),salary int);
desc emp101;
insert into emp101 values(1,'a',1000);
insert into emp101 values(2,'b',2000);
insert into emp101 values(3,'c',3000);
insert into emp101 values(4,'d',5000);
select * from emp101;

create table emp200(id int, name varchar(20),salary int);
insert into emp200 values(1,'a',1000);
insert into emp200 values(3,'c',2000);
insert into emp200 values(5,'h',3000);
insert into emp200 values(7,'i',5000);
select * from emp200;

select * from emp101 union select * from emp200;

select * from emp101 except select * from emp200;

select * from emp101 intersect select * from emp200;
select * from emp101 union all select * from emp200;
select * from emp101 left join emp200 on emp101.id=emp200.id;
select * from emp101 right join emp200 on emp101.id=emp200.id;

select * from emp101 left join emp200 on emp101.id=emp200.id union all select * from emp101 right join emp200 on emp101.id=emp200.id;

create table emp300(roll int,per int);
insert into emp300 values(1,10);
insert into emp300 values(2,20);
insert into emp300 values(3,null);
insert into emp300 values(4,30);
insert into emp300 values(5,null);

select count(per) from emp300;
select count(*) from emp300;
select max(per) from emp300;
select min(per) from emp300;

delimiter //
create procedure sp()
begin
select * from emp300;
end //

delimiter ;
call sp()
delimiter //
create procedure fry1()
begin select age,address from customer where name='hardik';
end //
delimiter ;
call fry1();

delimiter //
create procedure fry2(inout age1 int,name1 varchar(10))
begin
select age into age1 from customer where name=name1;
end //
delimiter ;
call fry2(@age,'komal');
select @age;

create table item(id int, itemid int,price int,pricerating varchar(20));
desc item;
insert into item values (1,100,34.5,'expensive');
insert into item values (2,145,2.3,'cheap');
insert into item values (3,100,34.5,'expensive');
insert into item values (4,100,34.5,'expensive');
insert into item values (5,145,10,'affordable');

select * from item;

select 
count(id) as itemscount,
sum(case
when pricerating= 'expensive' then 1
else 0
end
)as expensiveitemscount
from item;

select id,itemid,price,pricerating,
case when price<10 then 'cheap'
when price<20 then 'affordable'
else 'expensive'
end as pricerating12222
from item;