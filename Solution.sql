USE mydatabase;

/*---------------------------------------PART-A: UPDATE------------------------------------------*/

# Student Table
CREATE TABLE student(
    roll_no INT UNIQUE,
    student_name CHAR(50) NOT NULL,
    age INT CHECK(age >= 18),
    admission_date DATE,
    fees DECIMAL(10,2) CHECK(fees > 0)
);

INSERT INTO student VALUES (101,'Goutham',23,'2022-09-17',15000);
INSERT INTO student VALUES (102,'Sagar',22,'2022-08-10',12500);
INSERT INTO student VALUES (103,'Nikhil',21,'2022-10-27',14750);
INSERT INTO student VALUES (104,'Varshith',23,'2022-06-23',22500);
INSERT INTO student VALUES (105,'Harsha',23,'2022-11-18',10900);

SELECT * FROM student;

# Exercise 1
# Update the student name of roll number 101 to 'Rahul Sharma'.

UPDATE student SET student_name ='Rahul Sharma' WHERE roll_no=101;

# Exercise 2
# Increase fees of roll number 102 to 45000.

UPDATE student SET fees=45000 WHERE roll_no=102;

# Exercise 3
# Change admission date of roll number 103 to '2025-06-01'.

UPDATE student SET admission_date='2025-06-01' WHERE roll_no=103;

# Exercise 4
# Update age of roll number 104 to 22.

UPDATE student SET age=22 WHERE roll_no=104;

# Exercise 5
# Increase fees of all students by 5000.

UPDATE student SET fees=fees+5000 WHERE roll_no IS NOT NULL;

SELECT * FROM student;

---------------------------------------------------------------------------------------------------

# Employee Table

CREATE TABLE employees(
    emp_id INT UNIQUE,
    emp_name CHAR(50) NOT NULL,
    joining_date DATE,
    salary DECIMAL(10,2) CHECK(salary > 0)
);

INSERT INTO employees VALUES(1,'Manoj','2025-06-05',25500);
INSERT INTO employees VALUES(2,'Amit','2025-06-05',29000);
INSERT INTO employees VALUES(3,'Vineesh','2025-06-05',37500);
INSERT INTO employees VALUES(4,'Kalyan','2025-06-05',42000);
INSERT INTO employees VALUES(5,'Pavan','2025-06-05',52550);

SELECT * FROM employees;

# Exercise 6
# Update salary of employee 1 to 50000.

UPDATE employees SET salary=50000 WHERE emp_id=1;

# Exercise 7
# Change employee name from 'Amit' to 'Amit Kumar'.

UPDATE employees SET emp_name='Amit Kumar' WHERE emp_name='Amit';

# Exercise 8
# Update joining date of employee 2.

UPDATE employees SET joining_date='2025-10-08' WHERE emp_id=2;

# Exercise 9
# Increase salary of all employees by 10%.

UPDATE employees SET salary=salary*1.10;

# Exercise 10
# Update salary of employees earning less than 30000 to 30000.

UPDATE employees SET salary=30000 WHERE salary<30000;

---------------------------------------------------------------------------------------------------

# Product Table

CREATE TABLE product(
    product_code INT UNIQUE,
    product_name CHAR(50) NOT NULL,
    manufacture_date DATE,
    price DECIMAL(10,2) CHECK(price > 0)
);

# Inserting values into the table.
INSERT INTO product VALUES(1001,'Nothing','2026-02-03',85900);
INSERT INTO product VALUES(1002,'Samsung','2026-03-07',75900);
INSERT INTO product VALUES(1003,'Redmi','2025-10-03',13499);
INSERT INTO product VALUES(1004,'Motorala g15','2024-04-14',25999);
INSERT INTO product VALUES(1005,'Google pixel 6a','2025-07-11',74999);

# Exercise 11
# Update price of product 1001 to 1500.

UPDATE product SET price=1500 WHERE product_code=1001;

# Exercise 12
# Change product name of code 1002.

UPDATE product SET product_name='Apple Iphone 17 Pro' WHERE product_code=1002;

# Exercise 13
# Update manufacture date of all products.

UPDATE product SET manufacture_date='2026-06-16';

# Exercise 14
# Increase all prices by 5%.

UPDATE product SET price=price*1.05;

# Exercise 15
# Reduce prices greater than 10000 by 1000.
UPDATE product SET price=price-1000 WHERE price>10000;

SELECT * FROM product;

---------------------------------------------------------------------------------------------------

# Bank Account Table

CREATE TABLE account(
    account_no INT UNIQUE,
    customer_name CHAR(50) NOT NULL,
    open_date DATE,
    balance DECIMAL(12,2) CHECK(balance >= 0)
);

# Inserting values into the table.
INSERT INTO account VALUES(5001,'Harsha','2025-06-12',21500);
INSERT INTO account VALUES(5002,'Nikhil','2024-07-02',15000);
INSERT INTO account VALUES(5003,'Goutham','2023-09-12',27500);
INSERT INTO account VALUES(5004,'Sagar','2024-04-13',41500);
INSERT INTO account VALUES(5005,'Vishal','2025-05-17',11500);

# Exercise 16
# Deposit 10000 into account 5001.

UPDATE account SET balance=balance+10000 WHERE account_no=5001;

# Exercise 17
# Withdraw 5000 from account 5002.

UPDATE account SET balance=balance-5000 WHERE account_no=5002;

# Exercise 18
# Update customer name for account 5003.

UPDATE account SET customer_name='Praveen' WHERE account_no=5003;

# Exercise 19
# Change opening date of account 5004.

UPDATE account SET open_date='2026-06-16' WHERE account_no=5004;

# Exercise 20
# Add 2% interest to all accounts.

UPDATE account SET balance=balance*1.02;

SELECT * FROM account;
---------------------------------------------------------------------------------------------------

# Course Table

CREATE TABLE course(
    course_id INT UNIQUE,
    course_name CHAR(50) NOT NULL,
    start_date DATE,
    fees DECIMAL(10,2) CHECK(fees > 0)
);

# Inserting values into table. 
INSERT INTO course VALUES(101,'Java Programming','2026-03-15',15499);
INSERT INTO course VALUES(102,'Python','2026-01-12',19900);
INSERT INTO course VALUES(103,'Linux Programming','2026-04-05',11499);
INSERT INTO course VALUES(104,'DevOps','2026-02-10',7499);
INSERT INTO course VALUES(105,'C++','2026-01-17',13499);

# Exercise 21
# Update fees of course 101.

UPDATE course SET fees=25000 WHERE course_id=101;
 
# Exercise 22
# Change course name of course 102.

UPDATE course SET course_name='Java' WHERE course_id=102;

# Exercise 23
# Postpone start date of course 103.

UPDATE course SET start_date='2026-04-12' WHERE course_id=103;

# Exercise 24
# Increase fees of all courses by 1000.

UPDATE course SET fees=fees+1000;

# Exercise 25
# Update all course names to uppercase manually.

UPDATE course SET course_name=UPPER(course_name);

SELECT * FROM course;

---------------------------------------------------------------------------------------------------
/*---------------------------------------PART-B: DELETE------------------------------------------*/

# Student Table

# Exercise 26
#Delete the student with roll number 101.

DELETE FROM student WHERE roll_no=101;

# Exercise 27
# Delete all students admitted before '2024-01-01'.

DELETE FROM student WHERE admission_date<'2024-01-01';

# Exercise 28
# Delete students whose fees are greater than 50000.

DELETE FROM student WHERE fees>50000;

# Exercise 29
# Delete students whose age is greater than 25.

DELETE FROM student WHERE age>25;

# Exercise 30
# Delete all records from the student table.

DELETE FROM student;

SELECT * FROM student;

---------------------------------------------------------------------------------------------------

#Employee Table

# Exercise 31
# Delete employee with emp_id 1.

DELETE FROM employees WHERE emp_id=1;

# Exercise 32
# Delete employees who joined before '2020-01-01'.

DELETE FROM employees WHERE joining_date<'2020-01-01';

# Exercise 33
# Delete employees earning less than 25000.

DELETE FROM employees WHERE salary<25000;

# Exercise 34
# Delete employees whose names start with 'A'.

DELETE FROM employees WHERE emp_name LIKE 'A%';

# Exercise 35
# Delete all employee records.

DELETE FROM employees;

SELECT * FROM employees;

---------------------------------------------------------------------------------------------------

# Product Table

# Exercise 36
# Delete product with product code 1001.

DELETE FROM product WHERE product_code=1001;

# Exercise 37
# Delete products priced above 50000.

DELETE FROM product WHERE price>50000;

# Exercise 38
# Delete products manufactured before '2022-01-01'.

DELETE FROM product WHERE manufacture_date<'2022-01-01';

# Exercise 39
# Delete products whose names start with 'S'.

DELETE FROM product WHERE product_name LIKE 'S%';

# Exercise 40
# Delete all products.

DELETE FROM product;

SELECT * FROM product;

---------------------------------------------------------------------------------------------------

# Account Table

# Exercise 41
# Delete account number 5001.

DELETE FROM account WHERE account_no=5001;

# Exercise 42
# Delete accounts with balance equal to zero.

DELETE FROM account WHERE balance=0;

# Exercise 43
# Delete accounts opened before '2018-01-01'.

DELETE FROM account WHERE open_date<'2018-01-01';

# Exercise 44
# Delete customers whose names start with 'R'.

DELETE FROM account WHERE customer_name LIKE 'R%';

# Exercise 45
# Delete all account records.

DELETE FROM account;

SELECT * FROM account;

---------------------------------------------------------------------------------------------------

# Course Table

# Exercise 46
# Delete course 101.

DELETE FROM course WHERE course_id=101;

# Exercise 47
# Delete courses with fees greater than 50000.

DELETE FROM  course WHERE fees>50000;

# Exercise 48
# Delete courses starting before '2025-01-01'.

DELETE FROM course WHERE start_date < '2025-01-01';

# Exercise 49
# Delete courses whose names contain 'Java'.

DELETE FROM course WHERE course_name LIKE '%Java%';

# Exercise 50
# Delete all courses from the table.

DELETE FROM course;

SELECT * FROM course;



















