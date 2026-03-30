-- CREATE USER rentaluser WITH PASSWORD 'rentalpassword';

-- GRANT CONNECT ON DATABASE dvdrental TO rentaluser;

-- GRANT SELECT ON TABLE customer TO rentaluser;
-- SET ROLE rentaluser;
-- SELECT * FROM customer;
-- RESET ROLE;

-- CREATE ROLE rental;
-- GRANT rental TO rentaluser;
-- ALTER ROLE rentaluser INHERIT;
-- GRANT rental TO rentaluser;

-- GRANT INSERT, UPDATE ON TABLE rental TO rental;
-- GRANT UPDATE ON TABLE rental TO rental;
-- GRANT ALL PRIVILEGES ON SEQUENCE rental_rental_id_seq TO rental;
-- GRANT USAGE ON SCHEMA public TO rental;
-- SET ROLE rentaluser;

-- INSERT INTO rental (rental_date, inventory_id, customer_id, return_date, staff_id)
-- VALUES (NOW(), 1, 1, NOW() + INTERVAL '3 days', 1);

-- UPDATE rental SET return_date = NOW() WHERE rental_id = 32302;

-- RESET ROLE;

-- REVOKE INSERT ON TABLE rental FROM rental;

-- SET ROLE rentaluser;

-- INSERT INTO rental (rental_date, inventory_id, customer_id, return_date, staff_id)
-- VALUES (NOW(), 1, 1, NOW() + INTERVAL '3 days', 1);

-- SELECT c.customer_id, c.first_name, c.last_name
-- FROM customer c
-- JOIN rental r ON c.customer_id = r.customer_id
-- JOIN payment p ON c.customer_id = p.customer_id
-- GROUP BY c.customer_id
-- LIMIT 1;

-- CREATE ROLE client_mary_smith LOGIN PASSWORD 'password';

-- ALTER TABLE rental ENABLE ROW LEVEL SECURITY;
-- ALTER TABLE payment ENABLE ROW LEVEL SECURITY;

-- CREATE POLICY rental_policy_mary
-- ON rental
-- FOR SELECT
-- TO client_mary_smith
-- USING (customer_id = 1);

-- CREATE POLICY payment_policy_mary
-- ON payment
-- FOR SELECT
-- TO client_mary_smith
-- USING (customer_id = 1);

-- GRANT SELECT ON rental TO client_mary_smith;
-- GRANT SELECT ON payment TO client_mary_smith;

-- SET ROLE client_mary_smith;

-- SELECT * FROM rental;

-- SELECT * FROM payment;

-- RESET ROLE;