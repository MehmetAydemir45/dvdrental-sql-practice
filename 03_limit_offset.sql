-- Q18: List the 5 highest payments.
-- TR: En yüksek 5 ödemeyi listeleyin.
SELECT payment_id, amount
FROM payment
ORDER BY amount DESC
LIMIT 5;

-- Q19: Take the 10 longest films, skip the first 3, and return the next 5 (LIMIT + OFFSET).
-- TR: En uzun 10 filmden ilk 3'ünü atlayıp sonraki 5'ini getirin (LIMIT + OFFSET).
SELECT title, length
FROM film
ORDER BY length DESC
LIMIT 5 OFFSET 3;

-- Q20: Write the same query as Q19 using FETCH FIRST ... ROWS ONLY.
-- TR: Q19'daki sorguyu FETCH FIRST ... ROWS ONLY ile yazın.
SELECT title, length
FROM film
ORDER BY length DESC
OFFSET 3
FETCH FIRST 5 ROWS ONLY;
