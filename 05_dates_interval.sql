-- Q31: List payments made in February 2007 only.
-- TR: Sadece Şubat 2007'de yapılan ödemeleri listeleyin.

SELECT *
FROM payment
WHERE EXTRACT(YEAR FROM payment_date) = 2007
  AND EXTRACT(MONTH FROM payment_date) = 2;

-- Q32: Show rental_date in "DD.MM.YYYY" format using TO_CHAR.
-- TR: rental_date'i TO_CHAR ile "DD.MM.YYYY" formatında gösterin.

select TO_CHAR(rental_date,'DD.MM.YYYY') AS  rental_date_formatted from rental


-- Q33: Show the rental duration (return_date - rental_date) as "rental_duration". Skip rentals not returned yet.
-- TR: Kiralama süresini (return_date - rental_date) "rental_duration" olarak gösterin. İade edilmemişler gelmesin.

SELECT return_date - rental_date AS rental_duration
FROM rental
WHERE return_date IS NOT NULL;


-- Q34: Add 7 days to rental_date using INTERVAL and show it as "due_date".
-- TR: rental_date'e INTERVAL ile 7 gün ekleyip "due_date" olarak gösterin.

SELECT rental_date,
       rental_date + INTERVAL '7 days' AS due_date
FROM rental;


-- Q35: Show the difference between customer create_date and today using AGE.
-- TR: Müşterinin create_date'i ile bugün arasındaki farkı AGE ile gösterin.


SELECT create_date,
       AGE(create_date) AS customer_age
FROM customer;



-- Q36: Convert rental_rate to INTEGER using ::, next to the original value. Then do the same with CAST.
-- TR: rental_rate'i :: ile INTEGER'a çevirip gerçek değeriyle yan yana gösterin. Sonra aynısını CAST ile yapın.


SELECT rental_rate,
       rental_rate::integer AS rate_cast_1,
       CAST(rental_rate AS integer) AS rate_cast_2
FROM film;


-- Q37: In the address table, show "None" when address2 is NULL (COALESCE).
-- TR: address tablosunda address2 NULL ise "None" yazdırın (COALESCE).


SELECT address,
       COALESCE(address2, 'None') AS address2
FROM address;


    -- Q38: Calculate replacement_cost / NULLIF(rental_rate - 0.99, 0).
-- Films with rental_rate = 0.99 should return NULL instead of an error.
-- TR: replacement_cost / NULLIF(rental_rate - 0.99, 0) işlemini yapın.
-- rental_rate = 0.99 olan filmlerde hata yerine NULL gelmeli.

SELECT title,
       rental_rate,
       replacement_cost / NULLIF(rental_rate - 0.99, 0) AS result
FROM film;


-- Q39: Label films by length using CASE WHEN:
-- under 60 = 'Short', 60 to 120 = 'Medium', over 120 = 'Long'.
-- TR: Filmleri süreye göre CASE WHEN ile etiketleyin:
-- 60'tan kısa = 'Short', 60-120 arası = 'Medium', 120'den uzun = 'Long'.

SELECT title,
       length,
       CASE
           WHEN length < 60 THEN 'Short'
           WHEN length BETWEEN 60 AND 120 THEN 'Medium'
           ELSE 'Long'
       END AS length_category
FROM film;





