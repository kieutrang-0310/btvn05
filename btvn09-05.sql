SELECT 
    film_id,
    title,
    rating,
    length,
    rental_rate
FROM film
WHERE rating = 'PG'
  AND length > 120
  AND rental_rate > 2.99
ORDER BY rental_rate DESC;

UPDATE film
SET rental_rate = rental_rate / 2
WHERE rating = 'PG'
  AND length > 120
  AND rental_rate > 2.99;
