# DVD Rental SQL Practice

I'm learning PostgreSQL. This repo has the practice questions I solve on the `dvdrental` sample database, with my own queries.

## Database
- [Download dvdrental](https://neon.com/postgresqltutorial/dvdrental.zip)
- [Schema and info](https://neon.com/postgresql/getting-started/sample-database)
- [How to load it](https://neon.com/postgresql/getting-started/load-postgresql-sample-database)

## Files
| File | Topics |
|---|---|
| `01_select_order_by.sql` | SELECT, AS, ORDER BY, DISTINCT |
| `02_where_like_null.sql` | WHERE, BETWEEN, LIKE, NOT, NULL |
| `03_limit_offset.sql` | LIMIT, OFFSET, FETCH |
| `04_functions.sql` | String and math functions |
| `05_dates_interval.sql` | Date functions, INTERVAL |
| `06_cast_case.sql` | CAST, COALESCE, NULLIF, CASE |

More topics coming as I learn them.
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


-- Q7: List the title and length of films longer than 180 minutes.
-- TR: Süresi 180 dakikadan uzun filmlerin title ve length bilgisini listeleyin.

SELECT title, length
FROM film
WHERE length > 180;



-- Q8: List films with rental_rate = 4.99 AND replacement_cost below 20.
-- TR: rental_rate'i 4.99 olan VE replacement_cost'u 20'den küçük filmleri listeleyin.

SELECT title, rental_rate, replacement_cost
FROM film
WHERE rental_rate = 4.99 AND replacement_cost < 20;


-- Q9: List films with a length between 60 and 90 minutes (inclusive).
-- TR: Süresi 60 ile 90 dakika arasında (dahil) olan filmleri listeleyin.

SELECT title, length
FROM film
WHERE length BETWEEN 60 AND 90;


-- Q10: List films with a length NOT between 60 and 150 minutes.
-- TR: Süresi 60 ile 150 dakika arasında OLMAYAN filmleri listeleyin.

SELECT title, length
FROM film
WHERE length NOT BETWEEN 60 AND 150;


-- Q11: List customers whose first name starts with "A".
-- TR: Adı "A" ile başlayan müşterileri listeleyin.

SELECT first_name
FROM customer
WHERE first_name LIKE 'A%';


-- Q12: List customers whose last name ends with "son", case-insensitive (ILIKE).
-- TR: Soyadı "son" ile biten müşterileri büyük/küçük harf fark etmeden listeleyin (ILIKE).

SELECT first_name, last_name
FROM customer
WHERE last_name ILIKE '%son';


-- Q13: List customers whose first name has exactly 4 letters (use _).
-- TR: Adı tam 4 harfli olan müşterileri listeleyin (_ kullanın).

SELECT first_name
FROM customer
WHERE first_name LIKE '____';


-- Q14: List films with "love" anywhere in the title, case-insensitive.
-- TR: Başlığında "love" geçen filmleri harf duyarlılığı olmadan listeleyin.

	SELECT  title FROM film
	where title ILIKE '%love%';


-- Q15: List rentals where return_date is NULL (not returned yet).
-- TR: return_date'i NULL olan (henüz iade edilmemiş) kiralamaları listeleyin.

select return_date,rental_id from rental 
where return_date is  null;


-- Q16: List the first 10 rentals that have been returned (IS NOT NULL + LIMIT).
-- TR: İade edilmiş ilk 10 kiralamayı listeleyin (IS NOT NULL + LIMIT).

SELECT rental_id, return_date
FROM rental
WHERE return_date IS NOT NULL
LIMIT 10;


-- Q17: List films rated 'PG' or 'PG-13' that are shorter than 100 minutes.
-- TR: Rating'i 'PG' veya 'PG-13' olan, süresi 100 dakikadan kısa filmleri listeleyin.

SELECT rating,length ,title  FROM film
where rating IN ('PG-13','PG') and  length<100;

-- Q18: List the 5 highest payments.
-- TR: En yüksek 5 ödemeyi listeleyin.

SELECT payment_id, amount
FROM payment
ORDER BY amount DESC
LIMIT 5;

-- Q19: Take the 10 longest films, skip the first 3, and return the next 5 (LIMIT + OFFSET).
-- TR: En uzun 10 filmden ilk 3'ünü atlayıp sonraki 5'ini getirin (LIMIT + OFFSET).

select title,length from film 
order by  length desc
limit 5 offset 3

-- Q20: Write the same query using FETCH FIRST ... ROWS ONLY. FOR 19Q
-- TR: Aynı sorguyu FETCH FIRST ... ROWS ONLY ile yazın 19 SORU İCİN .

SELECT title, length
FROM film
ORDER BY length DESC
OFFSET 3
FETCH FIRST 5 ROWS ONLY;




