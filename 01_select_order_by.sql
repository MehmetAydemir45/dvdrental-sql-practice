-- Q1: List the title of each film as "film_name" and its length as "duration_minutes".
-- TR: Her filmin title'ını "film_name", length'ini "duration_minutes" takma adıyla listeleyin.
SELECT title AS film_name,
       length AS duration_minutes
FROM film;

-- Q2: Show each customer's first and last name combined as "full_name" (use ||).
-- TR: Müşterilerin ad ve soyadını || ile birleştirip "full_name" olarak gösterin.
SELECT first_name || ' ' || last_name AS full_name
FROM customer;

-- Q3: Write the same query using CONCAT_WS (separate with a space).
-- TR: Aynı sorguyu CONCAT_WS ile yazın (arada boşluk olsun).
SELECT CONCAT_WS(' ', first_name, last_name) AS full_name
FROM customer;

-- Q4: List films by rental_rate from highest to lowest, and by title A-Z for the same rate.
-- TR: Filmleri rental_rate'e göre büyükten küçüğe, aynı ücrettekileri title'a göre A-Z sıralayın.
SELECT title, rental_rate
FROM film
ORDER BY rental_rate DESC, title ASC;

-- Q5: List the unique rental_rate values in the film table.
-- TR: film tablosundaki benzersiz rental_rate değerlerini listeleyin.
SELECT DISTINCT rental_rate
FROM film;

-- Q6: Return one film per rating (DISTINCT ON). The longest film of each rating should be returned.
-- TR: Her rating için bir film getirin (DISTINCT ON). Her rating'in en uzun filmi gelsin.
SELECT DISTINCT ON (rating) rating, title, length
FROM film
ORDER BY rating, length DESC;
