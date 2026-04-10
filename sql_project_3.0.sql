show tables from sakila;
SELECT table_name, column_name, data_type, is_nullable, column_key
FROM information_schema.columns
WHERE table_schema = 'sakila'
ORDER BY table_name, ordinal_position;

#top 10 movies most rented

SELECT f.title, COUNT(r.rental_id) AS rental_count
FROM film f
JOIN inventory i ON f.film_id = i.film_id

JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY f.title
ORDER BY rental_count DESC
LIMIT 10;

#revenue by store
SELECT s.store_id, SUM(p.amount) AS total_revenue
FROM payment p
JOIN staff st ON p.staff_id = st.staff_id
JOIN store s ON st.store_id = s.store_id
GROUP BY s.store_id;
show columns from payment;

#top 5 customers by spending
SELECT c.customer_id, c.first_name, c.last_name, SUM(p.amount) AS total_spent
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spent DESC
LIMIT 5;

#monthly rental trend
SELECT DATE_FORMAT(r.rental_date, '%Y-%m') AS month, COUNT(*) AS rentals
FROM rental r
GROUP BY month
ORDER BY month;
#actors appearing in most films
SELECT a.actor_id, a.first_name, a.last_name, COUNT(fa.film_id) AS film_count
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name
ORDER BY film_count DESC
LIMIT 10;


SELECT customer_id, first_name, last_name, email
FROM customer;


SELECT title, length
FROM film
WHERE length > 120;

SELECT rating, COUNT(*) AS film_count
FROM film
GROUP BY rating;

#average rental duration per category
SELECT c.name AS category, AVG(f.rental_duration) AS avg_duration
FROM film f
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
group BY c.name;

#total payment collected per staff member
SELECT st.staff_id, st.first_name, st.last_name, SUM(p.amount) AS total_collected
FROM staff st
JOIN payment p ON st.staff_id = p.staff_id
GROUP BY st.staff_id, st.first_name, st.last_name;


#customer who spend above average
SELECT customer_id, SUM(amount) AS total_spent
FROM payment
GROUP BY customer_id
HAVING SUM(amount) > (SELECT AVG(amount) FROM payment);

#customer ranking by total payment
SELECT customer_id, SUM(amount) AS total_spent,
       RANK() OVER (ORDER BY SUM(amount) DESC) AS ranking
FROM payment
GROUP BY customer_id;

#films never rented

#revenue contribution percentage by category
SELECT c.name AS category,
       SUM(p.amount) AS category_revenue,
       ROUND(SUM(p.amount) * 100 / (SELECT SUM(amount) FROM payment), 2) AS percentage
FROM payment p
JOIN rental r ON p.rental_id = r.rental_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film_category fc ON i.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
GROUP BY c.name
ORDER BY percentage DESC;

