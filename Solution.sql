USE cdg_hyd_jfs_053;
SELECT * FROM employee_personal;
SELECT * FROM product;
DROP TABLE Product;

CREATE TABLE product(
product_id INT UNIQUE NOT NULL,
NAME CHAR(100) NOT NULL,
short_description VARCHAR(500) DEFAULT 'NA',
price DECIMAL(10,2) NOT NULL,
manufacuturing_date DATE DEFAULT (CURDATE()),
category CHAR(100) NOT NULL,
sub_category CHAR(100) NOT NULL,
expiry_date DATETIME NOT NULL DEFAULT '2026-12-31 23:59:59',
purchase_date DATETIME DEFAULT NOW()
);

INSERT INTO product VALUES
(1,'kajal','Eye Makeup',345.67,'2026-06-16','makeup','painting','2026-12-31 23:59:59',NOW());

INSERT INTO product VALUES
(2,'eyetex','Eye Cosmetic',564.90,'2024-06-17','makeup','painting','2026-12-31 23:56:53',NOW());

INSERT INTO product VALUES
(3,'lipstick','Lip Cosmetic',566.90,'2024-06-18','makeup','painting','2026-12-31 23:59:59',NOW());

INSERT INTO product VALUES
(4,'lipbalm','Lip Care',557.90,'2024-06-19','makeup','painting','2026-12-31 23:59:59',NOW());

INSERT INTO product VALUES
(5,'eyetex','Eye Cosmetic',564.90,'2024-06-17','makeup','painting','2026-12-31 23:59:59',NOW());

INSERT INTO product VALUES
(6,'sindoor','Traditional Cosmetic',454.90,'2024-06-20','makeup','painting','2026-12-31 23:59:59',NOW());

INSERT INTO product VALUES
(7,'eyeliner','NA',512.90,'2021-06-18','makeup','painting','2026-12-31 23:59:59',NOW());

SELECT * FROM product;
UPDATE product SET short_description='I am  short description';
UPDATE product SET short_description='I am  short description'WHERE product_id=7;
UPDATE product SET short_description='I am  short description' WHERE product_id=7 AND manufacturing_date='2026--01';
UPDATE product SET category='jum jum', short_description='gthgggdf' WHERE manufacuturing_date='2021-06-18';
/*you deleted and back up using this */

INSERT INTO product_backup SELECT * FROM product;
INSERT INTO product_backup(product_id,name,short_description,price)SELECT product_id,name,short_description,price FROM product;
/*---------------------EXCERCISE------------------------------------------------*/
DROP TABLE student;
CREATE TABLE student(
    roll_no INT UNIQUE,
    student_name CHAR(50) NOT NULL,
    age INT CHECK(age >= 18),
    admission_date DATE,
    fees DECIMAL(10,2) CHECK(fees > 0)
);
INSERT INTO student VALUES(101,'chandu','19','20-09-24','23457898.89');
INSERT INTO student VALUES(102,'Sai','20','19-09-12','23467848.90');
INSERT INTO student VALUES(103,'venkat','58','21-09-14','45366378.09');
INSERT INTO student VALUES(104,'karthik','56','28-09-12','45678939');
SELECT * from student;
UPDATE student SET student_name='Rahul Sharma'WHERE roll_no=101;
UPDATE student SET fees='45000' WHERE  roll_no=102;
UPDATE student SET admission_date ='2025-06-01' WHERE roll_no=103;
UPDATE student SET roll_no=22 WHERE  roll_no=104;


UPDATE student SET fees='5000'where roll_no=101;
 UPDATE student SET fees='5000'where roll_no=102;
 UPDATE student SET fees='5000'where roll_no=103;
 UPDATE student SET fees='5000'where roll_no=22;
 
DROP TABLE employee; 
CREATE TABLE employee(
    emp_id INT UNIQUE,
    emp_name CHAR(50) NOT NULL,
    joining_date DATE,
    salary DECIMAL(10,2) CHECK(salary > 0)
);

INSERT INTO employee VALUES(1,'chandu','2025-02-14','500000');
INSERT INTO employee VALUES(2,'Sanju','2026-01-13','800000');
INSERT INTO employee VALUES(3,'sruja','2024-02-13','788900');
SELECT * from employee;
UPDATE employee SET salary= '50000' WHERE emp_id=1;
UPDATE employee SET emp_name='Amitkumar'WHERE emp_id=2;
UPDATE employee SET joining_date='2024-01-22' WHERE emp_id=2;
UPDATE employee SET salary = salary * 1.10;
UPDATE employee SET salary = 30000 WHERE salary < 30000;
DROP TABLE product;
CREATE TABLE product(
    product_code INT UNIQUE,
    product_name CHAR(50) NOT NULL,
    manufacture_date DATE,
    price DECIMAL(10,2) CHECK(price > 0)
);
INSERT INTO product VALUES(1001,'Kajal','2024-01-10',1200);
INSERT INTO product VALUES(1002,'Lipstick','2024-02-15',800);
INSERT INTO product VALUES(1003,'Sindoor','2024-03-20',15000);
INSERT INTO product VALUES(1004,'Perfume','2024-04-25',2000);
INSERT INTO product VALUES(1005,'Cream','2024-05-30',12000);
UPDATE product SET price = 1500 WHERE product_code = 1001;
UPDATE product SET product_name = 'NewProductName' WHERE product_code = 1002;
UPDATE product SET manufacture_date = '2024-06-22';
UPDATE product SET price = price - 1000 WHERE price > 10000;
UPDATE product SET price = price * 1.05;

UPDATE product SET price = price - 1000 WHERE price > 10000;
DROP TABLE account;
CREATE TABLE account(
    account_no INT UNIQUE,
    customer_name CHAR(50) NOT NULL,
    open_date DATE,
    balance DECIMAL(12,2) CHECK(balance >= 0)
);
INSERT INTO account VALUES(5001,'Chandu','2022-01-15',50000);
INSERT INTO account VALUES(5002,'Sai','2021-05-20',40000);
INSERT INTO account VALUES(5003,'Sanju','2020-08-10',30000);
INSERT INTO account VALUES(5004,'Karthik','2017-12-25',25000);
UPDATE account SET balance = balance + 10000 WHERE account_no = 5001;

UPDATE account SET balance = balance - 5000 WHERE account_no = 5002;
UPDATE account SET customer_name = 'saisanju' WHERE account_no = 5003;
UPDATE account SET open_date = '2024-06-22'WHERE account_no = 5004;

UPDATE account SET balance = balance * 1.02;
SELECT* from account;
DROP TABLE course;
CREATE TABLE course(
    course_id INT UNIQUE,
    course_name CHAR(50) NOT NULL,
    start_date DATE,
    fees DECIMAL(10,2) CHECK(fees > 0)
);
INSERT INTO course VALUES(101,'Java','2024-01-10',20000);
INSERT INTO course VALUES(102,'Python','2024-02-15',25000);
INSERT INTO course VALUES(103,'DBMS','2024-03-20',18000);
INSERT INTO course VALUES(104,'Cyber Security','2024-04-25',60000);
UPDATE course SET fees = 20000 WHERE course_id = 101;
UPDATE course SET course_name = 'Advanced Java' WHERE course_id = 102;
UPDATE course SET start_date = '2026-01-01' WHERE course_id = 103;
UPDATE course SET fees = fees + 1000;
SELECT * from course;
UPDATE course SET course_name = UPPER(course_name);

CREATE TABLE student(
    roll_no INT UNIQUE,
    student_name CHAR(50) NOT NULL,
    age INT CHECK(age >= 18),
    admission_date DATE,
    fees DECIMAL(10,2) CHECK(fees > 0)
);
INSERT INTO student VALUES(101,'Chandu',20,'2024-02-01',45000);
INSERT INTO student VALUES(102,'Sai',26,'2023-05-15',55000);
INSERT INTO student VALUES(103,'Sanju',22,'2024-03-10',40000);
INSERT INTO student VALUES(104,'Ram',27,'2022-08-20',60000);
DELETE FROM student
WHERE roll_no = 101;
DELETE FROM student WHERE admission_date < '2024-01-01';
DELETE FROM student WHERE fees > 50000;
DELETE FROM student WHERE age > 25;
DELETE FROM student;
select * from student;

CREATE TABLE employee(
    emp_id INT UNIQUE,
    emp_name CHAR(50) NOT NULL,
    joining_date DATE,
    salary DECIMAL(10,2) CHECK(salary > 0)
);
INSERT INTO employee VALUES(1,'Anil','2019-06-10',20000);
INSERT INTO employee VALUES(2,'Sai','2021-04-15',30000);
INSERT INTO employee VALUES(3,'Karthik','2022-07-20',45000);
INSERT INTO employee VALUES(4,'Ravi','2018-12-25',22000);

DELETE FROM employee
WHERE emp_id = 1;
DELETE FROM employee WHERE joining_date < '2020-01-01';
DELETE FROM employee
WHERE salary < 25000;
DELETE FROM employee
WHERE emp_name LIKE 'A%';
select * from employee;
DELETE FROM employee;



DELETE FROM product WHERE product_code = 1001;
DELETE FROM product WHERE price > 50000;
DELETE FROM product WHERE manufacture_date < '2022-01-01';
DELETE FROM product WHERE product_name LIKE 'S%';
DELETE FROM product;

DELETE FROM account WHERE account_no = 5001;

DELETE FROM account WHERE balance = 0;

DELETE FROM account WHERE open_date < '2018-01-01';

DELETE FROM account WHERE customer_name LIKE 'R%';

DELETE FROM account;
DELETE FROM course WHERE course_id = 101;
DELETE FROM course WHERE fees > 50000;
DELETE FROM course WHERE start_date < '2025-01-01';

DELETE FROM course WHERE course_name LIKE '%Java%';
DELETE FROM course;



