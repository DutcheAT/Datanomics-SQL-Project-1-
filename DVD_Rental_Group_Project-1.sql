-- SQL Assignment – Final Submission
-- Group Members:

-- Surafel Tariku
-- Meba Wondwesen
-- Lensa Tesema


--  SQL / Database Management

-- Assignment: DVD Rental Database – SQL Practical Exercises

-- 1. Write the DDL to create a new temporary table called new_customer with 
-- appropriate fields (first_name, last_name, email, address_id, active, etc.).

CREATE TEMPORARY TABLE NEW_CUSTOMER (
	CUSTOMER_ID INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	STORE_ID INT,
	FIRST_NAME VARCHAR(50),
	LAST_NAME VARCHAR(50),
	EMAIL VARCHAR(50),
	ADDRESS_ID INT,
	ACTIVEBOOL BOOLEAN,
	CREATE_DATE TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	LAST_UPDATE TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	ACTIVE INT
);

SELECT
	*
FROM
	NEW_CUSTOMER
	-- 2. Insert a record for the new customer into the new_customer table.
INSERT INTO
	NEW_CUSTOMER (
		STORE_ID,
		FIRST_NAME,
		LAST_NAME,
		EMAIL,
		ADDRESS_ID,
		ACTIVEBOOL,
		CREATE_DATE,
		LAST_UPDATE,
		ACTIVE
	)
VALUES
	(
		1,
		'Abebe',
		'Kebede',
		'abebe@gmail.com',
		10,
		TRUE,
		CURRENT_DATE,
		CURRENT_TIMESTAMP,
		1
	);

-- 3. Insert the customer into the main customer table based on the record in new_customer.


INSERT INTO
	CUSTOMER (
		STORE_ID,
		FIRST_NAME,
		LAST_NAME,
		EMAIL,
		ADDRESS_ID,
		ACTIVEBOOL,
		ACTIVE
	)
SELECT
	STORE_ID,
	FIRST_NAME,
	LAST_NAME,
	EMAIL,
	ADDRESS_ID,
	ACTIVEBOOL,
	ACTIVE
FROM
	NEW_CUSTOMER
SELECT
	*
FROM
	CUSTOMER
	-- 4. Simulate a new rental:Insert a new record into the rental table for this customer, including rental date, 
	-- inventory_id (assume it’s available), and staff_id.

	
INSERT INTO
	RENTAL (RENTAL_DATE, INVENTORY_ID, STAFF_ID, CUSTOMER_ID)
VALUES
	(CURRENT_TIMESTAMP, 6, 1, 601)
SELECT
	*
FROM
	RENTAL
	-- 5. Insert a corresponding payment record into the payment table for this rental, 
	-- recording the amount and payment date.
INSERT INTO
	PAYMENT (
		CUSTOMER_ID,
		STAFF_ID,
		RENTAL_ID,
		AMOUNT,
		PAYMENT_DATE
	)
VALUES
	(601, 1, 16050, 4.99, CURRENT_TIMESTAMP);

SELECT
	*
FROM
	PAYMENT
WHERE
	CUSTOMER_ID = 601
	
	-- Scenario 2: A new film is released and needs to be added to the system.
	-- 6.Create a temporary table new_film with fields such as title, description, release_year,
	-- language_id, rental_duration, rental_rate, length, replacement_cost, and rating.

	
CREATE TEMP TABLE NEW_FILM (
	TITLE VARCHAR(50),
	DESCRIPTION TEXT,
	RELEASE_YEAR INT,
	LANGUAGE_ID INT,
	RENTAL_DURATION INT,
	RENTAL_RATE NUMERIC,
	LENGTH INT,
	REPLACEMENT_COST NUMERIC,
	RATING VARCHAR(10)
)
SELECT
	*
FROM
	NEW_FILM
	-- 7. Insert a record for the new film into new_film table.

	
INSERT INTO
	NEW_FILM (
		TITLE,
		DESCRIPTION,
		RELEASE_YEAR,
		LANGUAGE_ID,
		RENTAL_DURATION,
		RENTAL_RATE,
		LENGTH,
		REPLACEMENT_COST,
		RATING
	)
VALUES
	(
		'Ghost Soldier',
		'An action movie about a soldier involved in a dangerous mission.',
		2026,
		1,
		5,
		4.99,
		120,
		25.99,
		'PG-13'
	)

	
	-- 8. Insert the new film into the main film table using the data from new_film.

	
INSERT INTO
	FILM (
		TITLE,
		DESCRIPTION,
		RELEASE_YEAR,
		LANGUAGE_ID,
		RENTAL_DURATION,
		RENTAL_RATE,
		LENGTH,
		REPLACEMENT_COST,
		RATING
	)
SELECT
	TITLE,
	DESCRIPTION,
	RELEASE_YEAR,
	LANGUAGE_ID,
	RENTAL_DURATION,
	RENTAL_RATE,
	LENGTH,
	REPLACEMENT_COST,
	RATING::MPAA_RATING
FROM
	NEW_FILM;

SELECT
	*
FROM
	FILM
WHERE
	TITLE = 'Ghost Soldier';

-- 9. Add inventory: insert 3 available copies of this new film into the inventory table, 
-- assigning them to different store locations.


INSERT INTO
	INVENTORY (FILM_ID, STORE_ID)
VALUES
	(
		(
			SELECT
				FILM_ID
			FROM
				FILM
			WHERE
				TITLE = 'Ghost Soldier'
			ORDER BY
				FILM_ID DESC
			LIMIT
				1
		),
		1
	),
	(
		(
			SELECT
				FILM_ID
			FROM
				FILM
			WHERE
				TITLE = 'Ghost Soldier'
			ORDER BY
				FILM_ID DESC
			LIMIT
				1
		),
		1
	),
	(
		(
			SELECT
				FILM_ID
			FROM
				FILM
			WHERE
				TITLE = 'Ghost Soldier'
			ORDER BY
				FILM_ID DESC
			LIMIT
				1
		),
		2
	);

SELECT
	*
FROM
	INVENTORY
WHERE
	FILM_ID = 1001
	
	-- Section 2: DQL — Data Query Language (SELECT, WHERE, Aggregates, GROUP BY, HAVING, ORDER BY, JOINS, Subqueries)
	-- General Analysis
	
	-- 8. List the top 10 longest movies along with their length and title.
	
SELECT
	LENGTH,
	TITLE,
	LENGTH
FROM
	FILM
ORDER BY
	LENGTH DESC
LIMIT
	10
	
	-- 9. Find all customers who have rented more than 10 movies.

	
SELECT
	COUNT(RENTAL_ID) AS RENTAL_TOTAL,
	CUSTOMER_ID
FROM
	RENTAL
GROUP BY
	CUSTOMER_ID
HAVING
	COUNT(RENTAL_ID) > 10
ORDER BY
	RENTAL_TOTAL DESC
	-- OR 
SELECT
	T C.CUSTOMER_ID,
	C.FIRST_NAME,
	C.LAST_NAME,
	COUNT(R.RENTAL_ID) AS TOTAL_RENTALS
FROM
	CUSTOMER C
	JOIN RENTAL R ON C.CUSTOMER_ID = R.CUSTOMER_ID
GROUP BY
	C.CUSTOMER_ID,
	C.FIRST_NAME,
	C.LAST_NAME
HAVING
	COUNT(R.RENTAL_ID) > 10
ORDER BY
	TOTAL_RENTALS DESC

	
	-- 10. Get the average rental rate for each movie rating (G, PG, R, etc.).

	
SELECT
	RATING,
	ROUND(AVG(RENTAL_RATE), 2) AS AVERAGE_RENTAL_RATE
FROM
	FILM
GROUP BY
	RATING
ORDER BY
	AVARAGE_RENTAL_RATE DESC

	
	-- 11. Find the top 5 cities with the most customers.

	
SELECT
	CI.CITY,
	COUNT(C.CUSTOMER_ID) AS TOTAL_CUSTOMERS
FROM
	CUSTOMER C
	JOIN ADDRESS A ON C.ADDRESS_ID = A.ADDRESS_ID
	JOIN CITY CI ON A.CITY_ID = CI.CITY_ID
GROUP BY
	CI.CITY
ORDER BY
	TOTAL_CUSTOMER DESC
LIMIT
	5

	
	-- 12. Show the total revenue (payment amount) collected by each staff member.

	
SELECT

	S.STAFF_ID,
	S.FIRST_NAME,
	S.LAST_NAME,
	COUNT(P.PAYMENT_ID) AS NUMBER_OF_PAYMENTS,
	ROUND(SUM(P.AMOUNT), 2) AS TOTAL_REVENUE
FROM
	STAFF S
	JOIN PAYMENT P ON S.STAFF_ID = P.STAFF_ID
GROUP BY
	S.STAFF_ID,
	S.FIRST_NAME,
	S.LAST_NAME
ORDER BY
	TOTAL_REVENUE DESC;

-- 13. Retrieve the 10 most rented films along with how many times each was rented.


SELECT
	F.TITLE,
	COUNT(R.RENTAL_ID) AS TOTAL_RENTALS
FROM
	FILM F
	JOIN INVENTORY I ON F.FILM_ID = I.FILM_ID
	JOIN RENTAL R ON I.INVENTORY_ID = R.INVENTORY_ID
GROUP BY
	F.FILM_ID,
	F.TITLE
ORDER BY
	TOTAL_RENTAL DESC
LIMIT
	10

	
	-- 14. Find the customer who has spent the most in total payments.

	
SELECT
	C.CUSTOMER_ID,
	C.FIRST_NAME,
	C.LAST_NAME,
	ROUND(SUM(P.AMOUNT), 2) AS TOTAL_SPENT
FROM
	CUSTOMER C
	JOIN PAYMENT P ON C.CUSTOMER_ID = P.CUSTOMER_ID
GROUP BY
	C.CUSTOMER_ID,
	C.FIRST_NAME,
	C.LAST_NAME
ORDER BY
	TOTAL_SPENT DESC
LIMIT
	1

	
	-- 15. List all movies that have never been rented.

	
SELECT
	TITLE
FROM
	FILM
EXCEPT
SELECT
	TITLE
FROM
	FILM
	JOIN INVENTORY ON FILM.FILM_ID = INVENTORY.FILM_ID
	JOIN RENTAL ON INVENTORY.INVENTORY_ID = RENTAL.INVENTORY_ID;

-- JOINs and Subqueries

-- 16. Show each rental, including customer full name, film title, and rental date.


SELECT
	C.FIRST_NAME || ' ' || C.LAST_NAME AS CUSTOMER_NAME,
	F.TITLE AS FILM_TITLE,
	R.RENTAL_DATE
FROM
	RENTAL R
	JOIN CUSTOMER C ON R.CUSTOMER_ID = C.CUSTOMER_ID
	JOIN INVENTORY I ON R.INVENTORY_ID = I.INVENTORY_ID
	JOIN FILM F ON I.FILM_ID = F.FILM_ID
ORDER BY
	R.RENTAL_DATE DESC;

-- 17. Display the customers who have rented a film categorized as “Comedy”.


SELECT
	C.CUSTOMER_ID,
	C.FIRST_NAME,
	C.LAST_NAME,
	CAT.NAME AS CATEGORY
FROM
	CUSTOMER C
	JOIN RENTAL R ON C.CUSTOMER_ID = R.CUSTOMER_ID
	JOIN INVENTORY I ON R.INVENTORY_ID = I.INVENTORY_ID
	JOIN FILM F ON I.FILM_ID = F.FILM_ID
	JOIN FILM_CATEGORY FC ON F.FILM_ID = FC.FILM_ID
	JOIN CATEGORY CAT ON FC.CATEGORY_ID = CAT.CATEGORY_ID
WHERE
	CAT.NAME = 'Comedy'
	
	-- 18. Find the names of staff members who processed rentals in 2006.

	
SELECT DISTINCT
	S.STAFF_ID,
	S.FIRST_NAME,
	S.LAST_NAME,
	COUNT(R.RENTAL_ID) AS TOTAL_RENTALS
FROM
	STAFF S
	JOIN RENTAL R ON S.STAFF_ID = R.STAFF_ID
WHERE
	R.RENTAL_DATE >= '2006-01-01'
	AND R.RENTAL_DATE < '2007-01-01'
GROUP BY
	S.STAFF_ID,
	S.FIRST_NAME,
	S.LAST_NAME
ORDER BY
	TOTAL_RENTALS DESC;

-- 19. Retrieve all customers who rented a film with a rental rate greater than the average rental rate.


SELECT DISTINCT
	C.CUSTOMER_ID,
	C.FIRST_NAME,
	C.LAST_NAME,
	F.TITLE AS FILM_TITLE,
	F.RENTAL_RATE,
	(
		SELECT
			ROUND(AVG(RENTAL_RATE), 2)
		FROM
			FILM
	) AS AVERAGE_RENTAL_RATE
FROM
	CUSTOMER C
	JOIN RENTAL R ON C.CUSTOMER_ID = R.CUSTOMER_ID
	JOIN INVENTORY I ON R.INVENTORY_ID = I.INVENTORY_ID
	JOIN FILM F ON I.FILM_ID = F.FILM_ID
WHERE
	F.RENTAL_RATE > (
		SELECT
			AVG(RENTAL_RATE)
		FROM
			FILM
	)
ORDER BY
	F.RENTAL_RATE DESC;

-- 20. List all actors who have appeared in more than 20 films.

SELECT
	A.ACTOR_ID,
	A.FIRST_NAME,
	A.LAST_NAME,
	COUNT(FA.FILM_ID) AS TOTAL_FILMS
FROM
	ACTOR A
	JOIN FILM_ACTOR FA ON A.ACTOR_ID = FA.ACTOR_ID
GROUP BY
	A.ACTOR_ID,
	A.FIRST_NAME,
	A.LAST_NAME
HAVING
	COUNT(FA.FILM_ID) > 20
ORDER BY
	TOTAL_FILMS DESC;

