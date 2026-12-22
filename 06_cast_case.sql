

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

-- Q40: Label payments by amount: under 2 = 'Low', 2 to 5 = 'Normal', over 5 = 'High'.
-- Show the 20 highest payments.
-- TR: Ödemeleri tutara göre etiketleyin: 2'den az = 'Low', 2-5 arası = 'Normal', 5'ten fazla = 'High'.
-- En yüksek 20 ödemeyi gösterin.


SELECT amount,
       CASE
           WHEN amount < 2 THEN 'Low'
           WHEN amount BETWEEN 2 AND 5 THEN 'Normal'
           ELSE 'High'
       END AS payment_level
FROM payment
ORDER BY amount DESC
LIMIT 20;



