-- Find the actor_id, first_name, last_name and total_combined_film_length of Drama films for every actor.
-- That is the result should list the names of all of the actors(even if an actor has not been in any Drama films)
-- and the total length of Drama films they have been in.
-- Look at the category table to figure out how to filter data for Drama films.
-- Order your results by all the actors first_name in ascending order.

SELECT actor.actor_id, actor.first_name, actor.last_name, COALESCE(SUM(film.length), 0) AS total_combined_film_length FROM actor
JOIN film_actor ON film_actor.actor_id = actor.actor_id
JOIN film_category ON film_category.film_id = film_actor.film_id
LEFT JOIN film ON film.film_id = film_category.film_id
AND film_category.category_id = (SELECT category_id FROM category WHERE name = 'Drama')

GROUP BY actor_id
ORDER BY actor.first_name ASC;