show databases;
use sakila;
show tables;
select * from customer;
select * from rental;
select customer.first_name, customer.last_name, rental.rental_date
from customer
join rental on customer.customer_id = rental.customer_id;
select * from address;
select customer.first_name, customer.last_name, address.address
from customer
join address on customer.address_id = address.address_id
where address.district in ("Alberta", "Texas");
select * from category;
select * from film_category;
select * from film;
select film.title as film_tile, category.name as category_name
from film
left join film_category on film.film_id = film_category.film_id
left join category on film_category.category_id = category.category_id
order by category.name;
select * from inventory;
select * from store;
select store.store_id, count(rental.rental_id) as total_rental
from store
join inventory on store.store_id = inventory.store_id
join rental on inventory.inventory_id = rental.inventory_id
group by store.store_id;
select category.name as category_name, count(film_category.film_id) as film_count
from category
join film_category on category.category_id = film_category.category_id
group by category.category_id, category.name
having count(film_category.film_id) > 50;
select film.title as Film_Title, "Mary Smith" as Customer_Name
from film
join inventory on film.film_id = inventory.film_id
join rental on inventory.inventory_id = rental.inventory_id
where rental.customer_id = (select customer_id from customer where first_name ="Mary" and last_name = "Smith");
select * from payment;
select film.title as Film_Title, sum(payment.amount) as Total_income
from film
join inventory on inventory.film_id = film.film_id
join rental on inventory.inventory_id = rental.inventory_id
join payment on rental.rental_id = payment.rental_id
group by film.film_id, film.title;
select * from actor;
select * from film_actor;
select actor.actor_id, concat(actor.first_name, ' ', actor.last_name) as Actor_Name,
count(film_actor.film_id) as Total_Films
from actor
left join film_actor on actor.actor_id = film_actor.actor_id
group by actor.actor_id, Actor_Name;
select rental_id, customer_id,
case when customer_id > 300 then "New Customer" else "Regular Customer" end as Customer_Type
from rental;



