USE codegnan_jfs_mazhar;
DROP TABLE student;
CREATE TABLE student (
    roll_no INT UNIQUE,
    student_name CHAR(50) NOT NULL,
    age INT CHECK (age >= 18),
    admission_date DATE,
    fees DECIMAL(10 , 2 ) CHECK (fees > 0)
);


UPDATE student
SET student_name = "Rahul Sharma"
WHERE roll_no = 101;

UPDATE student
SET fees = 45000
WHERE roll_no = 102;

UPDATE student
SET admission_date = "2025-06-01"
WHERE roll_no = 103;

UPDATE student
SET age = 22
WHERE roll_no = 104;

UPDATE student
SET fees = fees + 5000;


CREATE TABLE employee (
    emp_id INT UNIQUE,
    emp_name CHAR(50) NOT NULL,
    joining_date DATE,
    salary DECIMAL(10 , 2 ) CHECK (salary > 0)
);

UPDATE employee
SET salary = 50000
WHERE emp_id = 1;

UPDATE employee
SET emp_name = "Amit Kumar"
WHERE emp_name = "Amit";

UPDATE employee
SET joining_date = "2025-06-01"
WHERE emp_id = 2;

UPDATE employee
SET salary = salary * 1.10;

UPDATE employee
SET salary = 30000
WHERE salary < 30000;


CREATE TABLE product (
    product_code INT UNIQUE,
    product_name CHAR(50) NOT NULL,
    manufacture_date DATE,
    price DECIMAL(10 , 2 ) CHECK (price > 0)
);



UPDATE product
SET price = 1500
WHERE product_code = 1001;

UPDATE product
SET product_name = "Wireless Mouse"
WHERE product_code = 1002;

UPDATE product
SET manufacture_date = "2025-01-01";

UPDATE product
SET price = price * 1.05;

UPDATE product
SET price = price - 1000
WHERE price > 10000;


CREATE TABLE account (
    account_no INT UNIQUE,
    customer_name CHAR(50) NOT NULL,
    open_date DATE,
    balance DECIMAL(12 , 2 ) CHECK (balance >= 0)
);



UPDATE account
SET balance = balance + 10000
WHERE account_no = 5001;

UPDATE account
SET balance = balance - 5000
WHERE account_no = 5002;

UPDATE account
SET customer_name = "Rohit Sharma"
WHERE account_no = 5003;

UPDATE account
SET open_date = "2024-01-01"
WHERE account_no = 5004;

UPDATE account
SET balance = balance * 1.02;


CREATE TABLE course (
    course_id INT UNIQUE,
    course_name CHAR(50) NOT NULL,
    start_date DATE,
    fees DECIMAL(10 , 2 ) CHECK (fees > 0)
);


UPDATE course
SET fees = 35000
WHERE course_id = 101;

UPDATE course
SET course_name = "Advanced Python"
WHERE course_id = 102;

UPDATE course
SET start_date = "2025-07-01"
WHERE course_id = 103;

UPDATE course
SET fees = fees + 1000;

UPDATE course
SET course_name = UPPER(course_name);


DELETE FROM student
WHERE roll_no = 101;

DELETE FROM student
WHERE admission_date < "2024-01-01";

DELETE FROM student
WHERE fees > 50000;

DELETE FROM student
WHERE age > 25;

DELETE FROM student;


DELETE FROM employee
WHERE emp_id = 1;

DELETE FROM employee
WHERE joining_date < "2020-01-01";

DELETE FROM employee
WHERE salary < 25000;

DELETE FROM employee
WHERE emp_name LIKE "A%";

DELETE FROM employee;


DELETE FROM product
WHERE product_code = 1001;

DELETE FROM product
WHERE price > 50000;

DELETE FROM product
WHERE manufacture_date < "2022-01-01";

DELETE FROM product
WHERE product_name LIKE "S%";

DELETE FROM product;


DELETE FROM account
WHERE account_no = 5001;

DELETE FROM account
WHERE balance = 0;

DELETE FROM account
WHERE open_date < "2018-01-01";

DELETE FROM account
WHERE customer_name LIKE "R%";

DELETE FROM account;


DELETE FROM course
WHERE course_id = 101;

DELETE FROM course
WHERE fees > 50000;

DELETE FROM course
WHERE start_date < "2025-01-01";

DELETE FROM course
WHERE course_name LIKE "%Java%";

DELETE FROM course;