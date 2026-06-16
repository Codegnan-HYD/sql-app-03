USE mydb;

# PART-A: UPDATE

CREATE TABLE learners(
learner_id INT UNIQUE,
learner_name CHAR(50) NOT NULL,
learner_age INT CHECK(learner_age >= 18),
join_date DATE,
course_fee DECIMAL(10,2) CHECK(course_fee > 0)
);

INSERT INTO learners VALUES (201,'Rakesh',24,'2023-07-12',18000);
INSERT INTO learners VALUES (202,'Mahesh',22,'2023-08-15',21000);
INSERT INTO learners VALUES (203,'Kiran',21,'2023-09-20',17500);
INSERT INTO learners VALUES (204,'Rohit',23,'2023-10-11',25000);
INSERT INTO learners VALUES (205,'Teja',22,'2023-11-25',19500);

SELECT * FROM learners;

# Exercise 1
UPDATE learners SET learner_name='Arjun Verma' WHERE learner_id=201;


# Exercise 2
UPDATE learners SET course_fee=50000 WHERE learner_id=202;


# Exercise 3
UPDATE learners SET join_date='2026-01-15' WHERE learner_id=203;


# Exercise 4
UPDATE learners SET learner_age=24 WHERE learner_id=204;


# Exercise 5
UPDATE learners SET course_fee=course_fee+4000;

SELECT * FROM learners;



CREATE TABLE staff(
staff_id INT UNIQUE,
staff_name CHAR(50) NOT NULL,
hire_date DATE,
income DECIMAL(10,2) CHECK(income > 0)
);

INSERT INTO staff VALUES(11,'Surya','2025-04-05',28000);
INSERT INTO staff VALUES(12,'Anil','2025-04-05',32000);
INSERT INTO staff VALUES(13,'Prakash','2025-04-05',41000);
INSERT INTO staff VALUES(14,'Deepak','2025-04-05',48000);
INSERT INTO staff VALUES(15,'Tarun','2025-04-05',56000);

SELECT * FROM staff;

# Exercise 6
UPDATE staff SET income=55000 WHERE staff_id=11;


# Exercise 7
UPDATE staff SET staff_name='Anil Kumar' WHERE staff_name='Anil';


# Exercise 8
UPDATE staff SET hire_date='2025-12-20' WHERE staff_id=12;


# Exercise 9
UPDATE staff SET income=income*1.10;


# Exercise 10
UPDATE staff SET income=35000 WHERE income<35000;



CREATE TABLE gadgets(
gadget_id INT UNIQUE,
gadget_name CHAR(50) NOT NULL,
release_date DATE,
cost DECIMAL(10,2) CHECK(cost > 0)
);

INSERT INTO gadgets VALUES(2001,'OnePlus','2026-01-10',45999);
INSERT INTO gadgets VALUES(2002,'Vivo','2026-02-14',38999);
INSERT INTO gadgets VALUES(2003,'Realme','2025-12-11',19999);
INSERT INTO gadgets VALUES(2004,'Infinix','2025-08-19',16999);
INSERT INTO gadgets VALUES(2005,'iQOO','2025-09-22',29999);


# Exercise 11
UPDATE gadgets SET cost=2500 WHERE gadget_id=2001;


# Exercise 12
UPDATE gadgets SET gadget_name='Sony Xperia' WHERE gadget_id=2002;


# Exercise 13
UPDATE gadgets SET release_date='2026-06-20';


# Exercise 14
UPDATE gadgets SET cost=cost*1.05;


# Exercise 15
UPDATE gadgets SET cost=cost-1500 WHERE cost>10000;

SELECT * FROM gadgets;


CREATE TABLE banking(
acc_id INT UNIQUE,
holder_name CHAR(50) NOT NULL,
created_date DATE,
amount DECIMAL(12,2) CHECK(amount >= 0)
);

INSERT INTO banking VALUES(7001,'Karthik','2025-01-15',25000);
INSERT INTO banking VALUES(7002,'Naveen','2024-02-18',18000);
INSERT INTO banking VALUES(7003,'Ajay','2023-03-22',32000);
INSERT INTO banking VALUES(7004,'Vamshi','2024-05-16',45000);
INSERT INTO banking VALUES(7005,'Lokesh','2025-06-01',14000);

# Exercise 16
UPDATE banking SET amount=amount+12000 WHERE acc_id=7001;


# Exercise 17
UPDATE banking SET amount=amount-4000 WHERE acc_id=7002;


# Exercise 18
UPDATE banking SET holder_name='Srinivas' WHERE acc_id=7003;


# Exercise 19
UPDATE banking SET created_date='2026-06-20' WHERE acc_id=7004;


# Exercise 20
UPDATE banking SET amount=amount*1.02;

SELECT * FROM banking;



CREATE TABLE training(
training_id INT UNIQUE,
training_name CHAR(50) NOT NULL,
launch_date DATE,
amount_fee DECIMAL(10,2) CHECK(amount_fee > 0)
);

INSERT INTO training VALUES(301,'Data Science','2026-02-10',22000);
INSERT INTO training VALUES(302,'Cyber Security','2026-03-15',26000);
INSERT INTO training VALUES(303,'Cloud Computing','2026-04-20',24000);
INSERT INTO training VALUES(304,'AI Basics','2026-05-25',18000);
INSERT INTO training VALUES(305,'Web Development','2026-06-05',20000);

# Exercise 21
UPDATE training SET amount_fee=30000 WHERE training_id=301;


# Exercise 22
UPDATE training SET training_name='Machine Learning' WHERE training_id=302;


# Exercise 23
UPDATE training SET launch_date='2026-05-01' WHERE training_id=303;


# Exercise 24
UPDATE training SET amount_fee=amount_fee+1500;


# Exercise 25
UPDATE training SET training_name=UPPER(training_name);

SELECT * FROM training;



# PART-B: DELETE

# Exercise 26
DELETE FROM learners WHERE learner_id=201;


# Exercise 27
DELETE FROM learners WHERE join_date<'2025-01-01';


# Exercise 28
DELETE FROM learners WHERE course_fee>55000;


# Exercise 29
DELETE FROM learners WHERE learner_age>26;


# Exercise 30
DELETE FROM learners;

SELECT * FROM learners;


# Exercise 31
DELETE FROM staff WHERE staff_id=11;


# Exercise 32
DELETE FROM staff WHERE hire_date<'2021-01-01';


# Exercise 33
DELETE FROM staff WHERE income<30000;


# Exercise 34
DELETE FROM staff WHERE staff_name LIKE 'A%';


# Exercise 35
DELETE FROM staff;

SELECT * FROM staff;


# Exercise 36
DELETE FROM gadgets WHERE gadget_id=2001;


# Exercise 37
DELETE FROM gadgets WHERE cost>40000;


# Exercise 38
DELETE FROM gadgets WHERE release_date<'2023-01-01';


# Exercise 39
DELETE FROM gadgets WHERE gadget_name LIKE 'S%';


# Exercise 40
DELETE FROM gadgets;

SELECT * FROM gadgets;


# Exercise 41
DELETE FROM banking WHERE acc_id=7001;


# Exercise 42
DELETE FROM banking WHERE amount=0;


# Exercise 43
DELETE FROM banking WHERE created_date<'2019-01-01';


# Exercise 44
DELETE FROM banking WHERE holder_name LIKE 'S%';


# Exercise 45
DELETE FROM banking;

SELECT * FROM banking;



# Exercise 46
DELETE FROM training WHERE training_id=301;


# Exercise 47
DELETE FROM training WHERE amount_fee>50000;


# Exercise 48
DELETE FROM training WHERE launch_date<'2025-01-01';


# Exercise 49
DELETE FROM training WHERE training_name LIKE '%DATA%';


# Exercise 50
DELETE FROM training;

SELECT * FROM training;
