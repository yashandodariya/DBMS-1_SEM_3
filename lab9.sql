--Math functions

--Part – A:

--1. Display the result of 5 multiply by 30.

	SELECT 5*30

--2. Find out the absolute value of -25, 25, -50 and 50.

	SELECT ABS(-25)
	SELECT ABS(25)
	SELECT ABS(-50)
	SELECT ABS(50)

--3. Find smallest integer value that is greater than or equal to 25.2, 25.7 and -25.2.

	SELECT CEILING(25.2)
	SELECT CEILING(25.7)
	SELECT CEILING(-25.2)

--4. Find largest integer value that is smaller than or equal to 25.2, 25.7 and -25.2.
	
	SELECT FLOOR(25.2)
	SELECT FLOOR(25.7)
	SELECT FLOOR(-25.2)
	
--5. Find out remainder of 5 divided 2 and 5 divided by 3.

	SELECT 5%2,5%3

--6. Find out value of 3 raised to 2nd power and 4 raised 3rd power.

	SELECT POWER(3,2)
	SELECT POWER(3,3)

--7. Find out the square root of 25, 30 and 50.

	SELECT SQRT(25)
	SELECT SQRT(30)
	SELECT SQRT(50)

--8. Find out the square of 5, 15, and 25.

	SELECT SQUARE(5)
	SELECT SQUARE(15)
	SELECT SQUARE(25)

--9. Find out the value of PI.

	SELECT PI()

--10. Find out round value of 157.732 for 2, 0 and -2 decimal points.

	SELECT ROUND(157.732,2)
	SELECT ROUND(157.732,0)
	SELECT ROUND(157.732,-2)

--11. Find out exponential value of 2 and 3.

	SELECT EXP(2)
	SELECT EXP(3)

--12. Find out logarithm having base e of 10 and 2.

	SELECT LOG(10),LOG(2)

--13. Find out logarithm having base b having value 10 of 5 and 100.

	SELECT LOG(5,10),LOG(100,10)

--14. Find sine, cosine and tangent of 3.1415.

	SELECT SIN(3.1415),COS(3.1415),TAN(3.1415)

--15. Find sign of -25, 0 and 25.

	SELECT SIGN(-25),SIGN(0),SIGN(25)

--16. Generate random number using function.

	SELECT RAND()

--Part – B:

CREATE TABLE  EMP_MASTER_1(
	EMPNO INT,
	EMPNAME VARCHAR(50),
	JOININGDATE DATETIME,
	SALARY DECIMAL(8,2),
	COMMISSION INT,
	CITY VARCHAR(30),
	DEPTCODE VARCHAR(10)
	)

INSERT INTO  EMP_MASTER_1 VALUES
	(101,'KEYUR','2002-01-05',12000.00,4500,'RAJKOT','3@g'),
	(102,'HARDIK','2004-02-15',14000.00,2500,'AHMEDABAD','3@'),
	(103,'KAJAL','2006-03-14',15000.00,3000,'BARODA','3-GD'),
	(104,'BHOOMI','2005-06-23',125000.00,1000,'AHMEDABAD','1A3D'),
	(105,'HARMIT','2004-02-15',14000.00,2000,'RAJKOT','312A')

--DROP TABLE EMP_MASTER_1

SELECT * FROM EMP_MASTER_1

--1. Display the result of Salary plus Commission.

	ALTER TABLE EMP_MASTER_1
	ALTER COLUMN SALARY INT

	SELECT SALARY+COMMISSION AS SUM
	FROM EMP_MASTER_1

--2. Find smallest integer value that is greater than or equal to 55.2, 35.7 and -55.2.


--3. Find largest integer value that is smaller than or equal to 55.2, 35.7 and -55.2.
--4. Find out remainder of 55 divided 2 and 55 divided by 3.

	SELECT 55%2,55%3

--5. Find out value of 23 raised to 2nd power and 14 raised 3rd power.

	SELECT POWER(23,2),POWER(14,3)

--Part – C:

--1. Retrieve the details of employees whose total earnings (Salary + Commission) are greater than 15000.

	SELECT * 
	FROM EMP_MASTER_1
	WHERE (SALARY + COMMISSION)>15000

--2. Find the details of employees whose commission is more than 25% of their salary.

	SELECT * 
	FROM EMP_MASTER_1
	WHERE COMMISSION>(SALARY*0.25)	

--3. List the employees who joined before 2005 and whose total earnings (Salary + Commission) are greater
--than 15000.

	SELECT * 
	FROM EMP_MASTER_1
	WHERE (SALARY + COMMISSION)>15000 AND JOININGDATE>'2005'

--4. Find employees whose total earnings (Salary + Commission) are at least double their salary.

	SELECT * 
	FROM EMP_MASTER_1
	WHERE (SALARY + COMMISSION)=(2*SALARY)


--String functions

--Part – A:

--1. Find the length of following. (I) NULL (II) ‘ hello ’ (III) Blank

	SELECT LEN(NULL)
	SELECT LEN('hello')
	SELECT LEN( )
--2. Display your name in lower & upper case.

	SELECT LOWER('YASH'),UPPER('yash')

--3. Display first three characters of your name.

	SELECT LEFT('YASH',3)

--4. Display 3rd to 10th character of your name.

	SELECT SUBSTRING('ANDODARIYA YASH M',3,7)

--5. Write a query to convert ‘abc123efg’ to ‘abcXYZefg’ & ‘abcabcabc’ to ‘ab5ab5ab5’ using REPLACE.

	SELECT REPLACE('abc123efg','123','XYZ')
	SELECT REPLACE('abcabcabc','c','5')

--6. Write a query to display ASCII code for ‘a’,’A’,’z’,’Z’, 0, 9.

	SELECT ASCII('a')
	SELECT ASCII('A')
	SELECT ASCII('z')
	SELECT ASCII('Z')
	SELECT ASCII('0')
	SELECT ASCII('9')

--7. Write a query to display character based on number 97, 65,122,90,48,57.

	SELECT CHAR(97)
	SELECT CHAR(65)
	SELECT CHAR(122)
	SELECT CHAR(90)
	SELECT CHAR(48)
	SELECT CHAR(57)

--8. Write a query to remove spaces from left of a given string ‘hello world       ‘.
	
	SELECT LTRIM('hello world      ')

--9. Write a query to remove spaces from right of a given string ‘     hello world      ‘.

	SELECT RTRIM('            hello world           ')

--10. Write a query to display first 4 & Last 5 characters of ‘SQL Server’.

	SELECT LEFT('SQL Server',4), RIGHT('SQL Server',5)

--11. Write a query to convert a string ‘1234.56’ to number (Use cast and convert function).

	SELECT CAST('1234.56' AS DECIMAL(6,2))
	SELECT CONVERT(DECIMAL(6,2),'1234.56')

--12. Write a query to convert a float 10.58 to integer (Use cast and convert function).
	
	SELECT CAST(10.58 AS INT)
	SELECT CONVERT(INT,10.58)

--13. Put 10 space before your name using function.

	SELECT SPACE(5) + 'YASH'

--14. Combine two strings using + sign as well as CONCAT ().

	SELECT 'YASH' + 'ANDODARIYA'
	SELECT CONCAT('YASH','  ','ANDODARIYA')
--15. Find reverse of “Darshan”.

	SELECT REVERSE('DARSHAN')

--16. Repeat your name 3 times.

	SELECT REPLICATE('YASH',3)

--Part – B: Perform following queries on EMP_MASTER table.

	SELECT * FROM EMP_MASTER_1

--1. Find the length of EMP Name and City columns.
	
	SELECT 
	EMPNAME,
	CITY,
	LEN(EMPNAME),
	LEN(CITY)
	FROM EMP_MASTER_1

--2. Display EMP Name and City columns in lower & upper case.

	SELECT 
	EMPNAME,CITY,
	LOWER('EMPNAME'),UPPER('EMPNAME'),
	LOWER('CITY'),UPPER('CITY')
	FROM EMP_MASTER_1 

--3. Display first three characters of EMP Name column.

	
	SELECT 
	EMPNAME,LEFT(EMPNAME,3)
	FROM EMP_MASTER_1 

--4. Display 3rd to 10th character of city column.

	
	SELECT 
	CITY,SUBSTRING(CITY,3,7)
	FROM EMP_MASTER_1 

--5. Write a query to display first 4 & Last 5 characters of EMP Name column.

	
	SELECT 
	EMPNAME,LEFT(EMPNAME,4),RIGHT(EMPNAME,5)
	FROM EMP_MASTER_1 

--Part – C: Perform following queries on EMP_MASTER table.

--1. Put 10 space before EMP Name using function.

	
	SELECT 
	EMPNAME,SPACE(5)+ EMPNAME
	FROM EMP_MASTER_1 

--2. Combine EMP Name and city columns using + sign as well as CONCAT ().

	
	SELECT 
	EMPNAME + CITY
	FROM EMP_MASTER_1 

	
	SELECT 
	CONCAT(EMPNAME,CITY)
	FROM EMP_MASTER_1 

--3. Combine all columns using + sign as well as CONCAT ().

	SELECT 
	EMPNAME + CITY + CAST(JOININGDATE AS VARCHAR(10)) + CAST(SALARY AS VARCHAR(7)) + CAST(COMMISSION AS VARCHAR(10)) + DEPTCODE
	FROM EMP_MASTER_1 

	
	SELECT 
	CONCAT(EMPNAME,CITY,CAST(JOININGDATE AS VARCHAR(10)),CAST(SALARY AS VARCHAR(7)),CAST(COMMISSION AS VARCHAR(10)),DEPTCODE)
	FROM EMP_MASTER_1 

--4. Combine the result as < EMP Name > Lives in <City>.
 
	SELECT 
	EMPNAME + ' LIVES IN ' + CITY
	FROM EMP_MASTER_1

--5. Combine the result as ‘EMP no of < EMP Name> is <EmpNo> .

	SELECT 
	' EMP NO OF ' + EMPNAME + ' IS ' + CAST(EMPNO AS VARCHAR(4))
	FROM EMP_MASTER_1

--6. Retrieve the names of all employee where the third character of the Name is a vowel.

	SELECT 
	EMPNAME
	FROM EMP_MASTER_1
	WHERE EMPNAME LIKE '--[A,E,I,O,U]'

--7. Concatenate the name and city of students who have a name that ends with the letter 'r' and a city that
--starts with 'R'.

	SELECT 
	CONCAT(EMPNAME,CITY)
	FROM EMP_MASTER_1 
	WHERE EMPNAME LIKE '%R' AND CITY LIKE 'R%'

--Date Functions

--Part – A:

--1. Write a query to display the current date & time. Label the column Today_Date.

	SELECT GETDATE() AS TODAY_DATE

--2. Write a query to find new date after 365 day with reference to today.

	SELECT DATEADD(DAY,365,GETDATE())

--3. Display the current date in a format that appears as may 5 1994 12:00AM.

	--SELECT FORMAT(GETDATE(),'MMM DD YY HH:MMTT') 
--4. Display the current date in a format that appears as 03 Jan 1995.
--5. Display the current date in a format that appears as Jan 04, 96.
--6. Write a query to find out total number of months between 31-Dec-08 and 31-Mar-09.

	SELECT DATEDIFF(MONTH,'2008-12-31','2009-12-31')

--7. Write a query to find out total number of hours between 25-Jan-12 7:00 and 26-Jan-12 10:30.

	SELECT DATEDIFF(HOUR,'2012-01-25 7:00' ,'2012-01-26 10:30')
	
--8. Write a query to extract Day, Month, Year from given date 12-May-16.

	SELECT DAY('2016-03-12') AS DAY,MONTH('2016-03-12') AS MONTH,YEAR('2016-03-12') AS YEAR

--9. Write a query that adds 5 years to current date.

	
	SELECT DATEADD(YY,5,GETDATE())

--10. Write a query to subtract 2 months from current date.

	SELECT DATEADD(MONTH,-2,GETDATE())

--11. Extract month from current date using datename () and datepart () function.

	SELECT DATENAME(MONTH,GETDATE())
	SELECT DATEPART(MONTH,GETDATE())

--12. Write a query to find out last date of current month.

	SELECT EOMONTH(GETDATE())

--13. Calculate your age in years and months.

	SELECT DATEDIFF(YEAR,'2006-10-26',GETDATE()),DATEDIFF(MONTH,'2006-10-26',GETDATE()) % 12

--Part – B: Perform following queries on EMP_MASTER table.

	SELECT * FROM EMP_MASTER_1

--1. Write a query to find new date after 365 days with reference to JoiningDate.

	SELECT JOININGDATE,
	DATEADD(DAY,365,JOININGDATE)
	FROM EMP_MASTER_1

--2. Write a query to find out total number of months between JoiningDate and 31-Mar-09.

	SELECT  JOININGDATE,
	DATEDIFF(MONTH,JOININGDATE,'2009-03-31')
	FROM EMP_MASTER_1

--3. Write a query to find out total number of years between JoiningDate and 14-Sep-10.

	SELECT  JOININGDATE,
	DATEDIFF(YEAR,JOININGDATE,'2009-03-31')
	FROM EMP_MASTER_1

--Part – C: Perform following queries on EMP_MASTER table.

--1. Write a query to extract Day, Month, Year from JoiningDate.

	SELECT JOININGDATE,
	DAY(JOININGDATE) AS DAY,
	MONTH(JOININGDATE) AS MONTH,
	YEAR(JOININGDATE) AS YEAR
	FROM EMP_MASTER_1

--2. Write a query that adds 5 years to JoiningDate.

	SELECT JOININGDATE,
	DATEADD(YY,5,JOININGDATE)
	FROM EMP_MASTER_1

--3. Write a query to subtract 2 months from JoiningDate.

	SELECT JOININGDATE,
	DATEADD(MONTH,-2,JOININGDATE)
	FROM EMP_MASTER_1

--4. Extract month from JoiningDate using datename () and datepart () function.

	SELECT JOININGDATE,
	DATENAME(MONTH,JOININGDATE),
	DATEPART(MONTH,JOININGDATE)
	FROM EMP_MASTER_1
	
--5. Select employee who joined between the 1st and 15th of any month in any year.

	SELECT JOININGDATE
	FROM EMP_MASTER_1
	WHERE DAY(JOININGDATE) BETWEEN 1 AND 15

--6. Find employee whose JoiningDate is the last day of any month.

	SELECT JOININGDATE
	FROM EMP_MASTER_1
	WHERE JOININGDATE=EOMONTH(JOININGDATE)

--7. List employee whose JoiningDate is during a leap year.

	SELECT EMPNAME,JOININGDATE
	FROM EMP_MASTER_1
	WHERE (YEAR(JOININGDATE)%4=0 AND
	YEAR(JOININGDATE)%100!=0) OR (YEAR(JOININGDATE)%400=0)
	