-- Find the film_title of all films which feature both UMA WOOD and FRED COSTNER
-- Order the results by film_title in descending order.
--  Warning: this is a tricky one and while the syntax is all things you know, you have to think a bit oustide the box 
--  to figure out how to get a table that shows pairs of actors in movies.

-- Put your query for Q5 here.
SELECT film.title AS film_title FROM

-- Uma's Specific Films
(SELECT film_id, actor_id FROM film_actor WHERE actor_id = (SELECT actor_id FROM actor WHERE first_name = 'UMA')) AS uma_film
INNER JOIN 
-- Fred Films
(SELECT film_id, actor_id FROM film_actor WHERE actor_id = (SELECT actor_id FROM actor WHERE first_name = 'FRED')) AS fred_film

ON uma_film.film_id = fred_film.film_id

INNER JOIN film ON uma_film.film_id = film.film_id
ORDER BY film_title DESC;
