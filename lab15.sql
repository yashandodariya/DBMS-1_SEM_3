--Part – A:

--Create below table with following constraints

--1. Do not allow SPI more than 10
--2. Do not allow Bklog less than 0.
--3. Enter the default value as ‘General’ in branch to all new records IF no other value is specified.

CREATE TABLE STU_MASTER(
	RNO INT PRIMARY KEY,
	NAME VARCHAR(20),
	BRANCH VARCHAR(10) DEFAULT('GENERAL'),
	SPI DECIMAL(3,2) CHECK(SPI<=10),
	BKLOG INT CHECK(BKLOG>=0)
)
--DROP TABLE STU_MASTER

INSERT INTO STU_MASTER VALUES
	(101,'RAJU','CE',8.80,0),
	(102,'AMIT','CE',2.20,3),
	(103,'SANJAY','ME',1.50,6),
	(104,'NEHA','EC',7.65,0),
	(105,'MEERA','EE',5.52,2),
	(106,'MAHESH',DEFAULT,4.50,3)

SELECT * FROM STU_MASTER

--4. Try to update SPI of Raju from 8.80 to 12.

	UPDATE STU_MASTER
	SET SPI=12
	WHERE NAME='RAJU'


--5. Try to update Bklog of Neha from 0 to -1

	UPDATE STU_MASTER
	SET BKLOG=-1
	WHERE NAME='RAJU'

--Part – B: Create table as per following schema with proper validation and try to insert data which violate your
--validation.

--1. Emp_details(Eid, Ename, Did, Cid, Salary, Experience)
--Dept_details(Did, Dname)
--City_details(Cid, Cname)

--TABLE 1

	CREATE TABLE EMP_DETAILS(
		EID INT,
		ENAME VARCHAR(20),
		DID INT CHECK(DID!=0),
		CID INT CHECK(CID!=0),
		SALARY DECIMAL CHECK(SALARY>=0),
		EXPERIENCE INT
)

INSERT INTO EMP_DETAILS VALUES
	(101,'YASH',1,2,1000,5)

SELECT * FROM EMP_DETAILS

		UPDATE EMP_DETAILS 
		SET DID=0
		WHERE ENAME='YASH'

		UPDATE EMP_DETAILS 
		SET SALARY=-1
		WHERE ENAME='YASH'

--TABLE 2

	CREATE TABLE DEPT_DETAILS(
		DID INT,
		DNAME VARCHAR(20) DEFAULT('NO_DNAME'),
	)

	INSERT INTO DEPT_DETAILS VALUES
		(101,'YASH'),
		(102,DEFAULT)

	SELECT * FROM DEPT_DETAILS

--TABLE 3

	CREATE TABLE CITY_DETAILS(
		CID INT,
		CNAME VARCHAR(20) DEFAULT('NO_CNAME'),
	)

	INSERT INTO CITY_DETAILS VALUES
		(101,'YASH'),
		(102,DEFAULT)

	SELECT * FROM CITY_DETAILS

--Part – C: Create table as per following schema with proper validation and try to insert data which violate your
--validation.


--1. Emp_info(Eid, Ename, Did, Cid, Salary, Experience)
--Dept_info(Did, Dname)
--City_info(Cid, Cname, Did))
--District(Did, Dname, Sid)
--State(Sid, Sname, Cid)
--Country(Cid, Cname)

	CREATE TABLE EMP_INFO(
		EID INT,
		ENAME VARCHAR(20),
		DID INT CHECK(DID!=0),
		CID INT CHECK(CID!=0),
		SALARY DECIMAL CHECK(SALARY>=0),
		EXPERIENCE INT
	)

	INSERT INTO EMP_INFO VALUES
		(101,'YASH',1,2,1000,5),
		(101,'YASH',1,2,1000,5),


	SELECT * FROM EMP_INFO
--2. Insert 5 records in each table.
--3. Display employeename, departmentname, Salary, Experience, City, District, State and country of all
--employees