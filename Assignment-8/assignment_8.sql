-- Assignment 8: SQL Aggregations and Business Metrics
-- Database: retail_company
-- Table: customers

-- ==========================================
-- Part A: Basic Aggregation
-- ==========================================

-- A1. Total customers

SELECT COUNT(*) AS total_customers
FROM customers;
-- A2. Average customer age

SELECT AVG(age) AS average_age
FROM customers;
-- A3. Youngest and oldest customer ages

SELECT MIN(age) AS youngest_age,
       MAX(age) AS oldest_age
FROM customers;
-- A4. Customers with a city

SELECT COUNT(city) AS customers_with_city
FROM customers;
-- A5. Customers without a city

SELECT COUNT(*) AS customers_without_city
FROM customers
WHERE city IS NULL;
-- A6. Gold members

SELECT COUNT(*) AS gold_members
FROM customers
WHERE membership = 'Gold';
-- A7. Platinum members

SELECT COUNT(*) AS platinum_members
FROM customers
WHERE membership = 'Platinum';
-- A8. Average age of Gold members

SELECT ROUND(AVG(age), 2) AS average_gold_age
FROM customers
WHERE membership = 'Gold';
-- ==========================================
-- Part B: GROUP BY
-- ==========================================

-- B9. Customers by state

SELECT state, COUNT(*) AS customer_count
FROM customers
GROUP BY state
ORDER BY customer_count DESC;
-- B10. Customers by city

SELECT COALESCE(city, 'Unknown City') AS city,
       COUNT(*) AS customer_count
FROM customers
GROUP BY city
ORDER BY customer_count DESC;

-- B11. Customers by membership

SELECT membership, COUNT(*) AS customer_count
FROM customers
GROUP BY membership
ORDER BY customer_count DESC;

-- B12. Average age by membership

SELECT membership,
       ROUND(AVG(age), 2) AS average_age
FROM customers
GROUP BY membership
ORDER BY average_age DESC;

-- B13. Age range by state

SELECT state,
       MIN(age) AS youngest_age,
       MAX(age) AS oldest_age
FROM customers
GROUP BY state
ORDER BY state ASC;

-- B14. State and membership combination

SELECT state,
       membership,
       COUNT(*) AS customer_count
FROM customers
GROUP BY state, membership
ORDER BY state ASC, customer_count DESC;

-- B15. Average age by state

SELECT state,
       ROUND(AVG(age), 2) AS average_age
FROM customers
GROUP BY state
ORDER BY average_age DESC;

-- ==========================================
-- Part C: HAVING
-- ==========================================

-- C16. States with more than two customers

SELECT state,
       COUNT(*) AS customer_count
FROM customers
GROUP BY state
HAVING COUNT(*) > 2
ORDER BY customer_count DESC;

-- C17. Membership tiers with at least five customers

SELECT membership,
       COUNT(*) AS customer_count
FROM customers
GROUP BY membership
HAVING COUNT(*) >= 5
ORDER BY customer_count DESC;

-- C18. Cities with average age above 35

SELECT city,
       ROUND(AVG(age), 2) AS average_age
FROM customers
WHERE city IS NOT NULL
GROUP BY city
HAVING AVG(age) > 35
ORDER BY average_age DESC;

-- C19. States with average age above 30
-- and at least two customers

SELECT state,
       COUNT(*) AS customer_count,
       ROUND(AVG(age), 2) AS average_age
FROM customers
GROUP BY state
HAVING AVG(age) > 30
       AND COUNT(*) >= 2
ORDER BY average_age DESC;

-- ==========================================
-- Part D: CASE and Conditional Aggregation
-- ==========================================

-- D20. Label every customer's age group

SELECT first_name,
       last_name,
       age,
       CASE
           WHEN age IS NULL THEN 'Unknown Age'
           WHEN age < 30 THEN 'Young Adult'
           WHEN age BETWEEN 30 AND 45 THEN 'Adult'
           ELSE 'Senior Customer'
       END AS age_group
FROM customers;

-- D21. Count customers by age group

SELECT age_group,
       COUNT(*) AS customer_count
FROM (
    SELECT CASE
        WHEN age IS NULL THEN 'Unknown Age'
        WHEN age < 30 THEN 'Young Adult'
        WHEN age BETWEEN 30 AND 45 THEN 'Adult'
        ELSE 'Senior Customer'
    END AS age_group
    FROM customers
) AS customer_age_groups
GROUP BY age_group
ORDER BY customer_count DESC;

-- D22. Count membership tiers in one row

SELECT
    COUNT(*) AS total_customers,
    COUNT(CASE WHEN membership = 'Gold'
          THEN 1 END) AS gold_members,
    COUNT(CASE WHEN membership = 'Silver'
          THEN 1 END) AS silver_members,
    COUNT(CASE WHEN membership = 'Platinum'
          THEN 1 END) AS platinum_members
FROM customers;

-- D23. Alternative age bands

SELECT age_band,
       COUNT(*) AS customer_count
FROM (
    SELECT CASE
        WHEN age IS NULL THEN 'Unknown Age'
        WHEN age < 30 THEN 'Under 30'
        WHEN age BETWEEN 30 AND 40 THEN '30 to 40'
        ELSE 'Over 40'
    END AS age_band
    FROM customers
) AS customer_age_bands
GROUP BY age_band
ORDER BY customer_count DESC;

-- D24. Membership status summary

SELECT membership,
       CASE
           WHEN membership = 'Gold' THEN 'Premium'
           WHEN membership = 'Silver' THEN 'Standard'
           WHEN membership = 'Platinum' THEN 'VIP'
           ELSE 'Unknown'
       END AS membership_status,
       COUNT(*) AS customer_count
FROM customers
GROUP BY membership
ORDER BY customer_count DESC;

-- ==========================================
-- Part E: Business Challenges
-- ==========================================

-- E1. Top three states

SELECT state,
       COUNT(*) AS customer_count
FROM customers
GROUP BY state
ORDER BY customer_count DESC, state ASC
LIMIT 3;

-- E2. Older membership tiers

SELECT membership,
       ROUND(AVG(age), 2) AS average_age
FROM customers
GROUP BY membership
HAVING AVG(age) > (
    SELECT AVG(age)
    FROM customers
)
ORDER BY average_age DESC;

-- E3. Customer concentration by city

SELECT city,
       COUNT(*) AS customer_count
FROM customers
WHERE city IS NOT NULL
GROUP BY city
HAVING COUNT(*) >= 2
ORDER BY customer_count DESC, city ASC;

-- E4. Management summary

SELECT
    COUNT(*) AS total_customers,
    ROUND(AVG(age), 2) AS average_age,
    MIN(age) AS youngest_age,
    MAX(age) AS oldest_age,
    COUNT(CASE WHEN membership = 'Gold'
          THEN 1 END) AS gold_members,
    COUNT(CASE WHEN membership = 'Silver'
          THEN 1 END) AS silver_members,
    COUNT(CASE WHEN membership = 'Platinum'
          THEN 1 END) AS platinum_members
FROM customers;

-- E5. State-level management view

SELECT
    state,
    COUNT(*) AS customer_count,
    ROUND(AVG(age), 2) AS average_age,
    COUNT(CASE WHEN membership = 'Gold'
          THEN 1 END) AS gold_members,
    COUNT(CASE WHEN membership = 'Platinum'
          THEN 1 END) AS platinum_members
FROM customers
GROUP BY state
ORDER BY customer_count DESC, state ASC;