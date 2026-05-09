-- =====================================================
-- INSERT_Askar_Askergazy.sql
-- =====================================================

-- 1. Add a favorite film into the film table

INSERT INTO film (
    title,
    description,
    release_year,
    language_id,
    rental_duration,
    rental_rate,
    length,
    replacement_cost,
    rating
)
VALUES (
    'INTERSTELLAR',
    'A science fiction movie about space travel and survival of humanity.',
    2014,
    1,
    14,
    4.99,
    169,
    19.99,
    'PG-13'
);

-- =====================================================
-- 2. Add actors into the actor table
-- =====================================================

INSERT INTO actor (first_name, last_name)
VALUES
('Matthew', 'McConaughey'),
('Anne', 'Hathaway'),
('Jessica', 'Chastain');

-- =====================================================
-- 3. Connect actors with the film in film_actor
-- =====================================================

-- Using subqueries to get generated IDs

INSERT INTO film_actor (actor_id, film_id)
VALUES
(
    (SELECT actor_id
     FROM actor
     WHERE first_name = 'Matthew'
       AND last_name = 'McConaughey'),
       
    (SELECT film_id
     FROM film
     WHERE title = 'INTERSTELLAR')
),

(
    (SELECT actor_id
     FROM actor
     WHERE first_name = 'Anne'
       AND last_name = 'Hathaway'),
       
    (SELECT film_id
     FROM film
     WHERE title = 'INTERSTELLAR')
),

(
    (SELECT actor_id
     FROM actor
     WHERE first_name = 'Jessica'
       AND last_name = 'Chastain'),
       
    (SELECT film_id
     FROM film
     WHERE title = 'INTERSTELLAR')
);

-- =====================================================
-- 4. Add the movie to store inventory
-- =====================================================

INSERT INTO inventory (film_id, store_id)
VALUES
(
    (SELECT film_id
     FROM film
     WHERE title = 'INTERSTELLAR'),
    1
);

INSERT INTO inventory (film_id, store_id)
VALUES
(
    (SELECT film_id
     FROM film
     WHERE title = 'INTERSTELLAR'),
    2
);