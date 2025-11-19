SELECT * FROM BOOK
SELECT * FROM AUTHOR
SELECT * FROM PUBLISHER

--Part – A:

--1. List all books with their authors.

	SELECT BOOK.Title,AUTHOR.AuthorName
	FROM BOOK 
	JOIN AUTHOR
	ON BOOK.AuthorID=AUTHOR.AuthorID

--2. List all books with their publishers.

	
	SELECT BOOK.Title,PUBLISHER.PublisherName
	FROM BOOK 
	JOIN PUBLISHER
	ON BOOK.AuthorID=PUBLISHER.PublisherID
	
--3. List all books with their authors and publishers.

	SELECT BOOK.Title,PUBLISHER.PublisherName,AUTHOR.AuthorName
	FROM BOOK 
	JOIN PUBLISHER ON BOOK.AuthorID=PUBLISHER.PublisherID
	JOIN AUTHOR ON BOOK.AuthorID=AUTHOR.AuthorID

--4. List all books published after 2010 with their authors and publisher and price.

	SELECT BOOK.Title,PUBLISHER.PublisherName,AUTHOR.AuthorName,BOOK.Price
	FROM BOOK 
	JOIN PUBLISHER ON BOOK.AuthorID=PUBLISHER.PublisherID
	JOIN AUTHOR ON BOOK.AuthorID=AUTHOR.AuthorID
	WHERE BOOK.PublicationYear<2010

--5. List all authors and the number of books they have written.

	SELECT AUTHOR.AuthorName,COUNT(BOOK.AuthorID)
	FROM AUTHOR
	JOIN BOOK
	ON BOOK.AuthorID=AUTHOR.AuthorID
	GROUP BY AUTHOR.AuthorName

--6. List all publishers and the total price of books they have published.

	SELECT PUBLISHER.PublisherName,SUM(BOOK.Price)
	FROM PUBLISHER
	JOIN BOOK
	ON BOOK.AuthorID=PUBLISHER.PublisherID
	GROUP BY PUBLISHER.PublisherName	

--7. List authors who have not written any books.

	SELECT AUTHOR.AuthorName
	FROM AUTHOR
	LEFT OUTER JOIN BOOK
	ON BOOK.AuthorID=AUTHOR.AuthorID
	WHERE BOOK.BookID IS NULL

--8. Display total number of Books and Average Price of every Author.
	
	SELECT AUTHOR.AuthorName,COUNT(BOOK.AuthorID) AS TOTAL_BOOK,SUM(BOOK.Price) AS TOTAL_SUM
	FROM AUTHOR
	JOIN BOOK
	ON BOOK.AuthorID=AUTHOR.AuthorID
	GROUP BY AUTHOR.AuthorName

--9. lists each publisher along with the total number of books they have published, sorted from highest to
--lowest.

	SELECT PUBLISHER.PublisherName,COUNT(BOOK.BookID) AS TOTAL_BOOK
	FROM BOOK
	JOIN PUBLISHER
	ON BOOK.PublisherID=PUBLISHER.PublisherID
	GROUP BY PUBLISHER.PublisherName


--10. Display number of books published each year.

	SELECT BOOK.PublicationYear,COUNT(BOOK.BookID)
	FROM BOOK
	GROUP BY BOOK.PublicationYear
	ORDER BY COUNT(BOOK.BookID) DESC

--Part – B:
--1. List the publishers whose total book prices exceed 500, ordered by the total price.

	SELECT PUBLISHER.PublisherName,SUM(BOOK.Price)
	FROM PUBLISHER
	JOIN BOOK
	ON BOOK.AuthorID=PUBLISHER.PublisherID
	GROUP BY PUBLISHER.PublisherName
	HAVING SUM(BOOK.Price)>500
	ORDER BY SUM(BOOK.Price) DESC

--2. List most expensive book for each author, sort it with the highest price.
	
	SELECT AUTHOR.AuthorName,MAX(PRICE)
	FROM BOOK
	JOIN AUTHOR
	ON BOOK.AuthorID=AUTHOR.AuthorID
	GROUP BY AuthorName
	ORDER BY MAX(PRICE) DESC