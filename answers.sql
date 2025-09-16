-- ============================================
-- task 1
-- ============================================

SELECT 
    paymentDate, 
    SUM(amount) AS total_payment
FROM payments
GROUP BY paymentDate
ORDER BY paymentDate DESC
LIMIT 5;


-- ============================================
-- task 2
-- ============================================

SELECT 
    customerName, 
    country, 
    AVG(creditLimit) AS avg_credit_limit
FROM customers
GROUP BY customerName, country;


-- ============================================
-- task 3
-- ============================================

SELECT 
    productCode, 
    quantityOrdered, 
    (quantityOrdered * priceEach) AS total_price
FROM orderdetails
GROUP BY productCode, quantityOrdered, priceEach;

SELECT 
    productCode, 
    SUM(quantityOrdered * priceEach) AS total_price
FROM orderdetails
GROUP BY productCode;


-- ============================================
-- task 4
-- ============================================

SELECT 
    checkNumber, 
    MAX(amount) AS max_payment
FROM payments
GROUP BY checkNumber;
