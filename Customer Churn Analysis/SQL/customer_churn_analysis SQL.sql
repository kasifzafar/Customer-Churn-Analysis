
CREATE DATABASE customer_churn_analysis;



CREATE TABLE customer_churn (
    customer_id VARCHAR(20) PRIMARY KEY,
    gender VARCHAR(20),
    senior_citizen VARCHAR(10),
    partner VARCHAR(10),
    dependents VARCHAR(10),
    tenure INT,
    phone_service VARCHAR(10),
    multiple_lines VARCHAR(30),
    internet_service VARCHAR(30),
    online_security VARCHAR(30),
    online_backup VARCHAR(30),
    device_protection VARCHAR(30),
    tech_support VARCHAR(30),
    streaming_tv VARCHAR(30),
    streaming_movies VARCHAR(30),
    contract VARCHAR(30),
    paperless_billing VARCHAR(10),
    payment_method VARCHAR(50),
    monthly_charges DECIMAL(10,2),
    total_charges DECIMAL(12,2),
    churn VARCHAR(10)
);



-- View all customers

SELECT * FROM customer_churn;




-- View the first 10 customers

SELECT *
FROM customer_churn
LIMIT 10;




-- View selected customer information

SELECT
    customer_id,
    gender,
    tenure,
    contract,
    monthly_charges,
    churn
FROM customer_churn;





-- Find total number of customers

SELECT COUNT(*) AS total_customers
FROM customer_churn;





-- Find the number of churned customers

SELECT COUNT(*) AS churned_customers
FROM customer_churn
WHERE churn = 'Yes';





-- Find the number of customers who stayed

SELECT COUNT(*) AS retained_customers
FROM customer_churn
WHERE churn = 'No';




-- Find average monthly charges

SELECT
    ROUND(AVG(monthly_charges), 2) AS average_monthly_charges
FROM customer_churn;





-- Find average customer tenure

SELECT
    ROUND(AVG(tenure), 2) AS average_tenure
FROM customer_churn;





-- Find minimum and maximum monthly charges

SELECT
    MIN(monthly_charges) AS minimum_monthly_charge,
    MAX(monthly_charges) AS maximum_monthly_charge
FROM customer_churn;





-- Find total monthly revenue

SELECT
    ROUND(SUM(monthly_charges), 2) AS total_monthly_revenue
FROM customer_churn;





--How many customers are there by gender?

SELECT
    gender,
    COUNT(*) AS customer_count
FROM customer_churn
GROUP BY gender;





-- How many customers are there by contract?

SELECT
    contract,
    COUNT(*) AS customer_count
FROM customer_churn
GROUP BY contract
ORDER BY customer_count DESC;





-- How many customers have churned vs stayed?

SELECT
    churn,
    COUNT(*) AS customer_count
FROM customer_churn
GROUP BY churn;





-- How many customers use each payment method?

SELECT
    payment_method,
    COUNT(*) AS customer_count
FROM customer_churn
GROUP BY payment_method
ORDER BY customer_count DESC;





-- How many customers use each internet service?

SELECT
    internet_service,
    COUNT(*) AS customer_count
FROM customer_churn
GROUP BY internet_service
ORDER BY customer_count DESC;






-- What is the overall churn rate?

SELECT
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM customer_churn;




-- Which contract has the highest churn rate?

SELECT
    contract,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM customer_churn
GROUP BY contract
ORDER BY churn_rate_percentage DESC;






-- Which payment method has the highest churn rate?

SELECT
    payment_method,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM customer_churn
GROUP BY payment_method
ORDER BY churn_rate_percentage DESC;







-- Which internet service has the highest churn rate?

SELECT
    internet_service,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM customer_churn
GROUP BY internet_service
ORDER BY churn_rate_percentage DESC;







-- Does technical support affect churn?

SELECT
    tech_support,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM customer_churn
GROUP BY tech_support
ORDER BY churn_rate_percentage DESC;