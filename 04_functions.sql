-- Q21: Show each film's title, rental_rate, and replacement_cost / rental_rate rounded to 2 decimals as "ratio".
-- TR: Her filmin title, rental_rate ve replacement_cost / rental_rate oranını 2 basamak yuvarlayarak "ratio" olarak gösterin.

SELECT title,
       rental_rate,
       ROUND(replacement_cost / rental_rate, 2) AS ratio
  
FROM film;

-- Q22: List customers with first name in UPPERCASE and last name in lowercase.
-- TR: Müşterilerin adını BÜYÜK, soyadını küçük harfle listeleyin.

SELECT UPPER(first_name) AS first_name_upper,
       LOWER(last_name) AS last_name_lower
FROM customer;

-- Q23: List film titles with INITCAP and their character count, longest title first.
-- TR: Film başlıklarını INITCAP ile ve harf sayısıyla listeleyin, en uzun başlık en üstte olsun.

SELECT INITCAP(title) AS title,
       LENGTH(title) AS title_length
FROM film
ORDER BY LENGTH(title) DESC;

-- Q24: Get the part of each customer's email before "@" using SPLIT_PART, as "username".
-- TR: E-postada "@" işaretinden önceki kısmı SPLIT_PART ile alıp "username" olarak gösterin.

SELECT SPLIT_PART(email, '@', 1) AS username
FROM customer;


-- Q25: Find the position of "@" in each customer's email using POSITION.
-- TR: E-postada "@" işaretinin kaçıncı karakterde olduğunu POSITION ile bulun.


SELECT email,
       POSITION('@' IN email) AS at_position
FROM customer;

-- Q26: Replace spaces in film titles with "_" (REPLACE) and show the first 10 rows.
-- TR: Film başlıklarındaki boşlukları "_" ile değiştirin (REPLACE), ilk 10 satırı gösterin.

SELECT title,
       REPLACE(title, ' ', '_') AS title_underscore
FROM film
LIMIT 10;


-- Q27: Show the first 3 letters of each title (LEFT), then "-", then the length. Example: ACA-86
-- TR: Başlığın ilk 3 harfini (LEFT), ardından "-" ve süreyi gösterin. Örnek: ACA-86

SELECT LEFT(title, 3) || '-' || length::text AS code
FROM film;


-- Q28: Show payment amount with CEIL, FLOOR, and ROUND as separate columns.
-- TR: Ödeme tutarını CEIL, FLOOR ve ROUND ile ayrı kolonlarda gösterin.

SELECT amount,
       CEIL(amount) AS amount_ceil,
       FLOOR(amount) AS amount_floor,
       ROUND(amount) AS amount_round
FROM payment;

-- Q29: List films with an even film_id using MOD.
-- TR: film_id'si çift olan filmleri MOD ile listeleyin.

SELECT film_id FROM film
where  mod(film_id,2) = 0;
