USE company;
CREATE TABLE customer (
    c_id INT PRIMARY KEY,
    cust_name VARCHAR(20),
    grade INT
);

CREATE TABLE orders (
    ord_no INT PRIMARY key,
    purch_amt DECIMAL(5,2),
    ord_date DATE,
    c_id INT,
    sid INT,
    FOREIGN KEY(c_id) REFERENCES customer(c_id) 
    ON DELETE CASCADE ON UPDATE cascade,
    FOREIGN KEY(sid) REFERENCES salesman(sid)
    on DELETE CASCADE ON UPDATE CASCADE
);

SELECT AVG(purch_amt) AS AVR_purch_amt
FROM orders;

SELECT COUNT(DISTINCT sid) 
FROM orders;

SELECT COUNT(*)
FROM customer
WHERE grade >= 200;

SELECT MAX(purch_amt)
FROM orders; 


