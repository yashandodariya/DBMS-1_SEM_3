CREATE TABLE STU_INFO(
	RNO INT,
	NAME VARCHAR(10),
	BRANCH VARCHAR(25)
)
INSERT INTO STU_INFO VALUES
	(101,'Raju','CE'),
	(102,'Amit','CE'),
	(103,'Sanjay','ME'),
	(104,'Neha ','EC'),
	(105,'Meera','EE'),
	(106,'Mahesh','ME')

SELECT * FROM STU_INFO

CREATE TABLE RESULT(
	RNO INT,
	SPI DECIMAL(2,1)
)
INSERT INTO RESULT VALUES
	(101,8.8),
	(102,9.2),
	(103,7.6),
	(104,8.2),
	(105,7.0),
	(107,8.9)

SELECT * FROM RESULT

CREATE TABLE EMPLOYEE_MASTER(
	EMPLOYEENO CHAR(3),
	NAME VARCHAR(10),
	MANAGERNO VARCHAR(25)
)
INSERT INTO EMPLOYEE_MASTER VALUES
	('E01','Tarun',NULL),
	('E02','Rohan','E02'),
	('E03','Priya','E03'),
	('E04','Milan ','E04'),
	('E05','Jay','E05'),
	('E06','Anjana','E06')

SELECT * FROM EMPLOYEE_MASTER

--Part – A:

--1. Combine information from student and result table using cross join or Cartesian product.

	SELECT * 
	FROM STU_INFO
	CROSS JOIN RESULT

--2. Perform inner join on Student and Result tables.
	
	SELECT * 
	FROM STU_INFO
	JOIN RESULT
	ON STU_INFO.RNO=RESULT.RNO

--3. Perform the left outer join on Student and Result tables.
	
	SELECT * 
	FROM STU_INFO
	LEFT OUTER JOIN RESULT
	ON STU_INFO.RNO=RESULT.RNO

--4. Perform the right outer join on Student and Result tables.

	SELECT * 
	FROM STU_INFO
	RIGHT OUTER JOIN RESULT
	ON STU_INFO.RNO=RESULT.RNO

--5. Perform the full outer join on Student and Result tables.+

	
	SELECT * 
	FROM STU_INFO
	FULL OUTER JOIN RESULT
	ON STU_INFO.RNO=RESULT.RNO

--6. Display Rno, Name, Branch and SPI of all students.

	SELECT STU_INFO.RNO,STU_INFO.NAME,STU_INFO.BRANCH,RESULT.SPI
	FROM STU_INFO
	JOIN RESULT
	ON STU_INFO.RNO=RESULT.RNO 

--7. Display Rno, Name, Branch and SPI of CE branch’s student only.
	
	SELECT STU_INFO.RNO,STU_INFO.NAME,STU_INFO.BRANCH,RESULT.SPI
	FROM STU_INFO
	JOIN RESULT
	ON STU_INFO.RNO=RESULT.RNO 
	WHERE STU_INFO.BRANCH='CE'

--8. Display Rno, Name, Branch and SPI of other than EC branch’s student only.

	SELECT STU_INFO.RNO,STU_INFO.NAME,STU_INFO.BRANCH,RESULT.SPI
	FROM STU_INFO
	JOIN RESULT
	ON STU_INFO.RNO=RESULT.RNO 
	WHERE STU_INFO.BRANCH != 'EC'

--9. Display average result of each branch.

	SELECT STU_INFO.BRANCH,AVG(RESULT.SPI)
	FROM STU_INFO
	JOIN RESULT
	ON STU_INFO.RNO=RESULT.RNO 
	GROUP BY BRANCH
		
--10. Display average result of CE and ME branch.

	SELECT STU_INFO.BRANCH,AVG(RESULT.SPI)
	FROM STU_INFO
	JOIN RESULT
	ON STU_INFO.RNO=RESULT.RNO 
	WHERE BRANCH='CE' OR BRANCH='ME'
	GROUP BY BRANCH
	
--11. Display Maximum and Minimum SPI of each branch.

	SELECT STU_INFO.BRANCH,MAX(RESULT.SPI) AS MAX,MIN(RESULT.SPI) AS MIN
	FROM STU_INFO
	JOIN RESULT
	ON STU_INFO.RNO=RESULT.RNO 
	GROUP BY BRANCH	

--12. Display branch wise student’s count in descending order.

	SELECT BRANCH,COUNT(*)
	FROM STU_INFO
	GROUP BY BRANCH	
	ORDER BY COUNT(*) DESC

--Part – B:

--1. Display average result of each branch and sort them in ascending order by SPI.

	SELECT STU_INFO.BRANCH,AVG(RESULT.SPI)
	FROM STU_INFO
	JOIN RESULT
	ON STU_INFO.RNO=RESULT.RNO 
	GROUP BY BRANCH	
	ORDER BY AVG(RESULT.SPI)

--2. Display highest SPI from each branch and sort them in descending order.

	SELECT STU_INFO.BRANCH,MAX(RESULT.SPI) AS MAX
	FROM STU_INFO
	JOIN RESULT
	ON STU_INFO.RNO=RESULT.RNO 
	GROUP BY BRANCH	
	ORDER BY MAX(RESULT.SPI) DESC

--Part – C:

--1. Retrieve the names of employee along with their manager’s name from the Employee table.

	SELECT E.NAME AS EMP,M.NAME AS MAN
	FROM EMPLOYEE_MASTER E
	JOIN EMPLOYEE_MASTER M
	ON E.MANAGERNO=M.EMPLOYEENO

	SELECT * FROM EMPLOYEE_MASTER
