USE codegnan_hyd_sanyu;


-- Student Table
DROP TABLE student;
CREATE TABLE student(
    roll_no INT UNIQUE,
    student_name CHAR(50) NOT NULL,
    age INT CHECK(age >= 18),
    admission_date DATE,
    fees DECIMAL(10,2) CHECK(fees > 0)
);

INSERT INTO student VALUES(101, 'Sanyu', 21, '2024-06-15', 40000.00);
INSERT INTO student VALUES(102, 'Sai', 20, '2024-07-10', 38000.00);
INSERT INTO student VALUES(103, 'Stephen', 22, '2023-08-20', 42000.00);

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




-- Employee Table
DROP TABLE employee;
CREATE TABLE employee(
    emp_id INT UNIQUE,
    emp_name CHAR(50) NOT NULL,
    joining_date DATE,
    salary DECIMAL(10,2) CHECK(salary > 0)
);

INSERT INTO employee VALUES(1, 'Sanyu', '2022-01-15', 28000.00);
INSERT INTO employee VALUES(2, 'Amit', '2021-05-20', 32000.00);
INSERT INTO employee VALUES(3, 'Sai', '2023-03-10', 25000.00);

-- Exercise 6:
UPDATE employee SET salary = 50000 WHERE emp_id = 1;

-- Exercise 7:
UPDATE employee SET emp_name = 'Amit Kumar' WHERE emp_name = 'Amit';

-- Exercise 8:
UPDATE employee SET joining_date = '2024-01-01' WHERE emp_id = 2;

-- Exercise 9:
UPDATE employee SET salary = salary + (salary * 0.10);

-- Exercise 10:
UPDATE employee SET salary = 30000 WHERE salary < 30000;


-- Product Table
DROP TABLE product;
CREATE TABLE product(
    product_code INT UNIQUE,
    product_name CHAR(50) NOT NULL,
    manufacture_date DATE,
    price DECIMAL(10,2) CHECK(price > 0)
);

INSERT INTO product VALUES(1001, 'Sanyu', '2024-01-10', 1200.00);
INSERT INTO product VALUES(1002, 'Sai', '2024-02-15', 8000.00);
INSERT INTO product VALUES(1003, 'Stephen', '2023-11-20', 15000.00);

-- Exercise 11:
UPDATE product SET price = 1500 WHERE product_code = 1001;

-- Exercise 12:
UPDATE product SET product_name = 'Sai Updated' WHERE product_code = 1002;

-- Exercise 13:
UPDATE product SET manufacture_date = '2025-01-01';

-- Exercise 14:
UPDATE product SET price = price + (price * 0.05);

-- Exercise 15:
UPDATE product SET price = price - 1000 WHERE price > 10000;


-- Bank Account Table
DROP TABLE account;
CREATE TABLE account(
    account_no INT UNIQUE,
    customer_name CHAR(50) NOT NULL,
    open_date DATE,
    balance DECIMAL(12,2) CHECK(balance >= 0)
);

INSERT INTO account VALUES(5001, 'Sanyu', '2022-04-10', 25000.00);
INSERT INTO account VALUES(5002, 'Sai', '2021-09-15', 18000.00);
INSERT INTO account VALUES(5003, 'Stephen', '2023-02-20', 32000.00);

-- Exercise 16:
UPDATE account SET balance = balance + 10000 WHERE account_no = 5001;

-- Exercise 17:
UPDATE account SET balance = balance - 5000 WHERE account_no = 5002;

-- Exercise 18:
UPDATE account SET customer_name = 'Stephen Prakash' WHERE account_no = 5003;

-- Exercise 19:
UPDATE account SET open_date = '2024-05-01' WHERE account_no = 5004;

-- Exercise 20:
UPDATE account SET balance = balance + (balance * 0.02);


-- Course Table
DROP TABLE course;
CREATE TABLE course(
    course_id INT UNIQUE,
    course_name CHAR(50) NOT NULL,
    start_date DATE,
    fees DECIMAL(10,2) CHECK(fees > 0)
);

INSERT INTO course VALUES(101, 'Sanyu', '2024-06-01', 15000.00);
INSERT INTO course VALUES(102, 'Sai', '2024-07-01', 12000.00);
INSERT INTO course VALUES(103, 'Stephen', '2024-08-01', 18000.00);

-- Exercise 21:
UPDATE course SET fees = 20000 WHERE course_id = 101;

-- Exercise 22:
UPDATE course SET course_name = 'Sai Updated' WHERE course_id = 102;

-- Exercise 23:
UPDATE course SET start_date = '2024-09-15' WHERE course_id = 103;

-- Exercise 24:
UPDATE course SET fees = fees + 1000;

-- Exercise 25:
-- UPPER is the keyword used to make the words from lower to upper case. 
UPDATE course SET course_name = UPPER(course_name);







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


-- Exercise 36:
DELETE FROM product WHERE product_code = 1001;

-- Exercise 37:
DELETE FROM product WHERE price > 50000;

-- Exercise 38:
DELETE FROM product WHERE manufacture_date < '2022-01-01';

-- Exercise 39:
-- LIKE S (here letter with s) so it is used for finding words starting with specific letter
DELETE FROM product WHERE product_name LIKE 'S%';

-- Exercise 40:
DELETE FROM product;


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


-- Exercise 46:
DELETE FROM course WHERE course_id = 101;

-- Exercise 47:
DELETE FROM course WHERE fees > 50000;

-- Exercise 48:
DELETE FROM course WHERE start_date < '2025-01-01';

-- Exercise 49:
-- LIKE is aslo used in the finding of specific words but between %%--
DELETE FROM course WHERE course_name LIKE '%Java%';

-- Exercise 50:
DELETE FROM course;