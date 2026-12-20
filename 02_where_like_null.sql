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
SELECT title
FROM film
WHERE title ILIKE '%love%';

-- Q15: List rentals where return_date is NULL (not returned yet).
-- TR: return_date'i NULL olan (henüz iade edilmemiş) kiralamaları listeleyin.
SELECT rental_id, return_date
FROM rental
WHERE return_date IS NULL;

-- Q16: List the first 10 rentals that have been returned (IS NOT NULL + LIMIT).
-- TR: İade edilmiş ilk 10 kiralamayı listeleyin (IS NOT NULL + LIMIT).
SELECT rental_id, return_date
FROM rental
WHERE return_date IS NOT NULL
LIMIT 10;

-- Q17: List films rated 'PG' or 'PG-13' that are shorter than 100 minutes.
-- TR: Rating'i 'PG' veya 'PG-13' olan, süresi 100 dakikadan kısa filmleri listeleyin.
SELECT title, rating, length
FROM film
WHERE rating IN ('PG-13', 'PG') AND length < 100;
