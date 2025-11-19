SELECT * FROM DEPT
SELECT * FROM PERSON

--Part – A:

--1. Combine information from Person and Department table using cross join or Cartesian product.

	SELECT * 
	FROM PERSON
	CROSS JOIN DEPT

--2. Find all persons with their department name

	SELECT DEPARTMENTNAME , PERSONNAME 
	FROM PERSON 
	JOIN DEPT
	ON DEPT.DepartmentID=PERSON.DepartmentID	

--3. Find all persons with their department name & code.

	SELECT DEPARTMENTNAME , PERSONNAME ,DepartmentCode
	FROM PERSON 
	JOIN DEPT
	ON DEPT.DepartmentID=PERSON.DepartmentID
	
--4. Find all persons with their department code and location.

	SELECT  PERSONNAME ,DepartmentCode,Location
	FROM PERSON 
	JOIN DEPT
	ON DEPT.DepartmentID=PERSON.DepartmentID
	
--5. Find the detail of the person who belongs to Mechanical department.

	SELECT *
	FROM PERSON
	JOIN DEPT
	ON DEPT.DepartmentID=PERSON.DepartmentID
	WHERE DEPT.DepartmentName='Mechenical'

--6. Final person’s name, department code and salary who lives in Ahmedabad city.

	SELECT  PERSONNAME ,DepartmentCode,Salary
	FROM PERSON 
	 LEFT OUTER JOIN DEPT
	ON DEPT.DepartmentID=PERSON.DepartmentID
	WHERE CITY='Ahmedabad'
		
--7. Find the person's name whose department is in C-Block.

	SELECT  PERSONNAME ,DepartmentCode
	FROM PERSON 
	JOIN DEPT
	ON DEPT.DepartmentID=PERSON.DepartmentID
	WHERE Location='C-Block'

--8. Retrieve person name, salary & department name who belongs to Jamnagar city.

	SELECT  PERSONNAME ,DepartmentName,Salary
	FROM PERSON 
	 LEFT OUTER JOIN DEPT
	ON DEPT.DepartmentID=PERSON.DepartmentID
	WHERE CITY='jamnagar'	

--9. Retrieve person’s detail who joined the Civil department after 1-Aug-2001.
	
	SELECT  *
	FROM PERSON 
	JOIN DEPT
	ON DEPT.DepartmentID=PERSON.DepartmentID
	WHERE DepartmentName='Civil' AND JoiningDate>'2001-08-01'

--10. Display all the person's name with the department whose joining date difference with the current date
--is more than 365 days.

	SELECT PERSONNAME
	FROM PERSON 
	JOIN DEPT
	ON DEPT.DepartmentID=PERSON.DepartmentID
	WHERE (GETDATE()-JoiningDate)>365

--11. Find department wise person counts.

	SELECT DepartmentName,COUNT(PERSONNAME)
	FROM PERSON
	JOIN DEPT
	ON DEPT.DepartmentID=PERSON.DepartmentID
	GROUP BY DepartmentName

--12. Give department wise maximum & minimum salary with department name.

	SELECT DepartmentName,MAX(SALARY),MIN(SALARY)
	FROM PERSON
	JOIN DEPT
	ON DEPT.DepartmentID=PERSON.DepartmentID
	GROUP BY DepartmentName
	
--13. Find city wise total, average, maximum and minimum salary.

	SELECT CITY,MAX(SALARY),MIN(SALARY),AVG(SALARY),SUM(SALARY)
	FROM PERSON
	JOIN DEPT
	ON DEPT.DepartmentID=PERSON.DepartmentID
	GROUP BY CITY

--14. Find the average salary of a person who belongs to Ahmedabad city.

	SELECT CITY,AVG(SALARY)
	FROM PERSON
	JOIN DEPT
	ON DEPT.DepartmentID=PERSON.DepartmentID
	WHERE CITY='Ahmedabad'
	GROUP BY CITY

--15. Produce Output Like: <PersonName> lives in <City> and works in <DepartmentName> Department. (In
--single column)

	SELECT PERSONNAME + ' lives in ' + CITY + ' and works in ' + DEPARTMENTNAME + ' Department '
	FROM PERSON 
	JOIN DEPT
	ON DEPT.DepartmentID=PERSON.DepartmentID

--Part – B:

--1. Produce Output Like: <PersonName> earns <Salary> from <DepartmentName> department monthly. (In
--single column)

	SELECT PERSONNAME + ' earns ' + CAST(Salary AS VARCHAR(10)) + ' from ' + DEPARTMENTNAME + ' Department monthly '
	FROM PERSON 
	JOIN DEPT
	ON DEPT.DepartmentID=PERSON.DepartmentID

--2. Find city & department wise total, average & maximum salaries.

	SELECT CITY,DepartmentName,MAX(SALARY),AVG(SALARY),SUM(SALARY)
	FROM PERSON
	JOIN DEPT
	ON DEPT.DepartmentID=PERSON.DepartmentID
	GROUP BY CITY,DepartmentName

--3. Find all persons who do not belong to any department.

	SELECT PERSONNAME
	FROM PERSON 
	LEFT OUTER JOIN DEPT
	ON DEPT.DepartmentID=PERSON.DepartmentID
	WHERE DepartmentName IS NULL

--4. Find all departments whose total salary is exceeding 100000.

	SELECT DepartmentName,SUM(SALARY)
	FROM PERSON 
	JOIN DEPT
	ON DEPT.DepartmentID=PERSON.DepartmentID
	GROUP BY DepartmentName
	HAVING SUM(SALARY) > 100000

--Part – C:

--1. List all departments who have no person.

	SELECT DepartmentName,COUNT(PERSONNAME)
	FROM PERSON
	JOIN DEPT
	ON DEPT.DepartmentID=PERSON.DepartmentID
	GROUP BY DepartmentName
	HAVING COUNT(PERSONNAME) IS NULL

--2. List out department names in which more than two persons are working.

	SELECT DepartmentName,COUNT(PERSONNAME)
	FROM PERSON
	JOIN DEPT
	ON DEPT.DepartmentID=PERSON.DepartmentID
	GROUP BY DepartmentName
	HAVING COUNT(PERSONNAME) > 2 

--3. Give a 10% increment in the computer department employee’s salary. (Use Update)

	UPDATE PERSON 
	SET PERSON.SALARY=PERSON.SALARY+(PERSON.SALARY*0.1)
	FROM PERSON 
	JOIN DEPT
	ON DEPT.DepartmentID=PERSON.DepartmentID
	WHERE DepartmentName='CE'

	SELECT * FROM PERSON
	JOIN DEPT
	ON DEPT.DepartmentID=PERSON.DepartmentID