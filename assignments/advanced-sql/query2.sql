-- We want to find out how many of each category of film GRACE MOSTEL has starred in.
-- So return a table with category_name and the count as the number_of_films that GRACE was in that category.
-- Your query should return a non-null value for every category even if GRACE has been in no films in that category.
-- Order by the category name in descending order.

SELECT category.name AS category_name, COUNT(film_actor.film_id) AS number_of_films FROM category
LEFT JOIN film_category ON film_category.category_id = category.category_id
LEFT JOIN film_actor ON film_actor.film_id = film_category.film_id 
AND film_actor.actor_id = (SELECT actor_id FROM actor WHERE first_name = 'GRACE' AND last_name = 'MOSTEL')
GROUP BY (category.name)
ORDER BY category.name DESC;