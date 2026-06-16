USE vamshi_jfs_53;

                        -- Part A: UPDATE
-- STUDENT TABLE
CREATE TABLE student(
    roll_no INT UNIQUE,
    student_name CHAR(50) NOT NULL,
    age INT CHECK(age >= 18),
    admission_date DATE,
    fees DECIMAL(10,2) CHECK(fees > 0)
);

INSERT INTO student VALUES(101,'Vamshi',22,'2026-04-08',40000.00);
INSERT INTO student VALUES(102,'Rakesh',23,'2025-06-08',15000.00);
INSERT INTO student VALUES(103,'Praveen',21,'2024-07-12',25000);
INSERT INTO student VALUES(104,'Sandeep',26,'2023-11-12',18000);
INSERT INTO student VALUES(105,'Anil',28,'2021-07-12',30000);

DROP TABLE student;

-- Exercise 1:
UPDATE student SET student_name = 'Rahul Sharma' WHERE roll_no = 101;
-- Exercise 2:
UPDATE student SET fees = 45000 WHERE roll_no = 102;
-- Exercise 3:
UPDATE student SET admission_date = '2025-06-01' WHERE roll_no = 103;
-- Exercise 4:
UPDATE student SET age = 22 WHERE roll_no = 104;
-- Exercise 5:
UPDATE student SET fees = fees + 5000;

SELECT * FROM student;


-- EMPLOYEE TABLE
CREATE TABLE employee(
    emp_id INT UNIQUE,
    emp_name CHAR(50) NOT NULL,
    joining_date DATE,
    salary DECIMAL(10,2) CHECK(salary > 0)
);

INSERT INTO employee VALUES(1,'Amit','2024-01-15',45000.00);
INSERT INTO employee VALUES(2,'Priya','2023-06-20',28000.00);
INSERT INTO employee VALUES(3,'Rahul','2022-09-10',35000.00);
INSERT INTO employee VALUES(4,'Sneha','2021-12-05',52000.00);
INSERT INTO employee VALUES(5,'Vikram','2020-03-18',25000.00);

-- Exercise 6:
UPDATE employee SET salary = 50000 WHERE emp_id = 1;

-- Exercise 7:
UPDATE employee SET emp_name = 'Amit Kumar' WHERE emp_name = 'Amit';

-- Exercise 8:
UPDATE employee SET joining_date = '2025-01-01' WHERE emp_id = 2;

-- Exercise 9:
UPDATE employee SET salary = salary * 0.1 + salary;

-- Exercise 10:
UPDATE employee SET salary = 30000 WHERE salary < 30000;

SELECT * FROM employee;


-- PRODUCT TABLE
CREATE TABLE product(
    product_code INT UNIQUE,
    product_name CHAR(50) NOT NULL,
    manufacture_date DATE,
    price DECIMAL(10,2) CHECK(price > 0)
);

INSERT INTO product VALUES(1001,'Laptop','2025-01-10',1200.00);
INSERT INTO product VALUES(1002,'Smartphone','2025-02-15',18000.00);
INSERT INTO product VALUES(1003,'Headphones','2025-03-20',2500.00);
INSERT INTO product VALUES(1004,'Monitor','2025-04-25',12000.00);
INSERT INTO product VALUES(1005,'Keyboard','2025-05-30',1500.00);

-- Exercise 11:
UPDATE product SET price = 1500 WHERE product_code = 1001;

-- Exercise 12:
UPDATE product SET product_name = 'Wireless Smartphone' WHERE product_code = 1002;

-- Exercise 13:
UPDATE product SET manufacture_date = '2026-01-01';

-- Exercise 14:
UPDATE product SET price = price + (price * 0.05);

-- Exercise 15:
UPDATE product SET price = price - 1000 WHERE price > 10000;

SELECT * FROM product;


-- BANK ACCOUNT TABLE
CREATE TABLE account(
    account_no INT UNIQUE,
    customer_name CHAR(50) NOT NULL,
    open_date DATE,
    balance DECIMAL(12,2) CHECK(balance >= 0)
);

INSERT INTO account VALUES(5001,'Ramesh','2022-01-15',50000.00);
INSERT INTO account VALUES(5002,'Suresh','2021-06-20',75000.00);
INSERT INTO account VALUES(5003,'Mahesh','2023-03-10',25000.00);
INSERT INTO account VALUES(5004,'Kiran','2020-09-05',100000.00);
INSERT INTO account VALUES(5005,'Anita','2024-02-18',45000.00);

-- Exercise 16:
UPDATE account SET balance = balance + 10000 WHERE account_no = 5001;

-- Exercise 17:
UPDATE account SET balance = balance - 5000 WHERE account_no = 5002;

-- Exercise 18:
UPDATE account SET customer_name = 'Mahesh Kumar' WHERE account_no = 5003;

-- Exercise 19:
UPDATE account SET open_date = '2025-01-01' WHERE account_no = 5004;

-- Exercise 20:
UPDATE account SET balance = balance + (balance * 0.02);

SELECT * FROM account;


-- COURSE TABLE
CREATE TABLE course(
    course_id INT UNIQUE,
    course_name CHAR(50) NOT NULL,
    start_date DATE,
    fees DECIMAL(10,2) CHECK(fees > 0)
);

INSERT INTO course VALUES(101,'Java Programming','2025-07-01',12000.00);
INSERT INTO course VALUES(102,'Python Programming','2025-08-01',10000.00);
INSERT INTO course VALUES(103,'Web Development','2025-09-01',15000.00);
INSERT INTO course VALUES(104,'Data Science','2025-10-01',20000.00);
INSERT INTO course VALUES(105,'SQL Basics','2025-11-01',8000.00);

-- Exercise 21:
UPDATE course SET fees = 14000 WHERE course_id = 101;

-- Exercise 22:
UPDATE course SET course_name = 'Advanced Python' WHERE course_id = 102;

-- Exercise 23:
UPDATE course SET start_date = '2025-12-01' WHERE course_id = 103;

-- Exercise 24:
UPDATE course SET fees = fees + 1000;

-- Exercise 25:
UPDATE course SET course_name = UPPER(course_name);

SELECT * FROM course;

                        -- Part B: DELETE
                        
-- STUDENT TABLE

-- Exercise 26:
DELETE FROM student WHERE roll_no = 101;

-- Exercise 27:
DELETE FROM student WHERE admission_date < '2024-01-01';

-- Exercise 28:
DELETE FROM student WHERE fees > 50000;

-- Exercise 29:
DELETE FROM student WHERE age > 25;

-- Exercise 30:
DELETE FROM student;

SELECT * FROM student;


-- EMPLOYEE TABLE

-- Exercise 31:
DELETE FROM employee WHERE emp_id = 1;

-- Exercise 32:
DELETE FROM employee WHERE joining_date < '2020-01-01';

-- Exercise 33:
DELETE FROM employee WHERE salary < 25000;

-- Exercise 34:
DELETE FROM employee WHERE emp_name LIKE 'A%';

-- Exercise 35:
DELETE FROM employee;

SELECT * FROM employee;


-- PRODUCT TABLE

-- Exercise 36:
DELETE FROM product WHERE product_code = 1001;

-- Exercise 37:
DELETE FROM product WHERE price > 50000;

-- Exercise 38:
DELETE FROM product WHERE manufacture_date < '2022-01-01';

-- Exercise 39:
DELETE FROM product WHERE product_name LIKE 'S%';

-- Exercise 40:
DELETE FROM product;

SELECT * FROM product;


-- ACCOUNT TABLE

-- Exercise 41:
DELETE FROM account WHERE account_no = 5001;

-- Exercise 42:
DELETE FROM account WHERE balance = 0;

-- Exercise 43:
DELETE FROM account WHERE open_date < '2018-01-01';

-- Exercise 44:
DELETE FROM account WHERE customer_name LIKE 'R%';

-- Exercise 45:
DELETE FROM account;

SELECT * FROM account;


-- COURSE TABLE

-- Exercise 46:
DELETE FROM course WHERE course_id = 101;

-- Exercise 47:
DELETE FROM course WHERE fees > 50000;

-- Exercise 48:
DELETE FROM course WHERE start_date < '2025-01-01';

-- Exercise 49:
DELETE FROM course WHERE course_name LIKE '%Java%';

-- Exercise 50:
DELETE FROM course;

SELECT * FROM course;
