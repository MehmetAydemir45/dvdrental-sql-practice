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


