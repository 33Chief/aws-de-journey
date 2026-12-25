CREATE OR REPLACE TABLE customers (customer_id INTEGER, name VARCHAR, state VARCHAR, signup_date DATE, segment VARCHAR);
INSERT INTO customers VALUES
(1,'Ava Brooks','GA','2023-01-15','Prime'),(2,'Ben Carter','FL','2023-02-03','Near-prime'),
(3,'Cara Diaz','GA','2023-03-22','Subprime'),(4,'Dev Patel','TX','2023-04-10','Prime'),
(5,'Ella Fox','NC','2023-05-05',NULL),(6,'Femi Gray','GA','2023-06-18','Near-prime'),
(7,'Gia Hart','TX','2023-07-01','Prime'),(8,'Hal Ito','FL','2023-08-12','Subprime'),
(9,'Ivy Jones','NC','2023-09-30','Prime'),(10,'Jay Kim',NULL,'2023-10-14','Near-prime');
CREATE OR REPLACE TABLE loans (loan_id INTEGER, customer_id INTEGER, issue_date DATE, amount DECIMAL(12,2), grade VARCHAR, term_months INTEGER, int_rate DECIMAL(5,3), status VARCHAR);
INSERT INTO loans VALUES
(101,1,'2023-02-01',12000,'A',36,0.072,'Fully Paid'),(102,2,'2023-03-01',8000,'C',36,0.145,'Current'),
(103,3,'2023-04-01',5000,'E',60,0.229,'Charged Off'),(104,4,'2023-05-01',25000,'A',60,0.068,'Current'),
(105,1,'2023-06-01',6000,'B',36,0.098,'Current'),(106,6,'2023-07-01',10000,'C',36,0.152,'Late (31-120 days)'),
(107,7,'2023-08-01',15000,'B',60,0.105,'Current'),(108,8,'2023-09-01',4000,'D',36,0.189,'Charged Off'),
(109,9,'2023-10-01',20000,'A',36,0.065,'Fully Paid'),(110,10,'2023-11-01',7000,'C',36,0.149,'Current'),
(111,3,'2024-01-01',3000,'E',36,0.241,'Default'),(112,5,'2024-02-01',9000,NULL,36,0.110,'Current'),
(113,12,'2024-03-01',11000,'B',60,0.102,'Current'),(114,4,'2024-04-01',NULL,'A',36,0.070,'Current');
CREATE OR REPLACE TABLE payments (payment_id INTEGER, loan_id INTEGER, pay_date DATE, amount DECIMAL(12,2));
INSERT INTO payments VALUES
(1,101,'2023-03-01',372.00),(2,101,'2023-04-01',372.00),(3,102,'2023-04-01',275.00),
(4,102,'2023-05-01',275.00),(5,103,'2023-05-01',176.00),(6,104,'2023-06-01',495.00),
(7,104,'2023-07-01',495.00),(8,105,'2023-07-01',193.00),(9,106,'2023-08-01',348.00),
(10,106,'2023-08-01',348.00),(11,107,'2023-09-01',322.00),(12,999,'2023-10-01',100.00);
