CREATE TABLE CUSTOMERS (
CustomersID INT PRIMARY KEY,
FullName VARCHAR (100),
Email VARCHAR (100),
Age INT
);

-- FullName thiếu NOT NULL tránh để trống
-- Email thiếu NOT NULL và UNIQUE tránh trùng Email 
-- Age thiếu Check để kiếm tra tuổi phải lớn hơn 0 

ALTER TABLE CUSTOMERS
MODIFY FullName VARCHAR(100) NOT NULL;

ALTER TABLE CUSTOMERS
MODIFY Email VARCHAR(100) NOT NULL;

ALTER TABLE CUSTOMERS
ADD CONSTRAINT unique_email UNIQUE (Email);

ALTER TABLE CUSTOMERS
ADD CONSTRAINT check_age CHECK(Age > 0);




