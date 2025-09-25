
CREATE TABLE Bank (
    bank_id INT PRIMARY KEY AUTO_INCREMENT,
    bank_name VARCHAR(100) NOT NULL UNIQUE,
    branch_name VARCHAR(100),
    address VARCHAR(255)
);

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) ,
    phone VARCHAR(20) ,
    email VARCHAR(100) ,
    address VARCHAR(255),
    bank_id INT,
    FOREIGN KEY (bank_id) REFERENCES Bank(bank_id)
);

CREATE TABLE Account (
    account_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT ,
    account_number VARCHAR(20) ,
    account_type VARCHAR(50) CHECK (account_type IN ('SAVINGS','CURRENT')),
    balance DECIMAL(15,2) DEFAULT 0,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);


CREATE TABLE Card (
    card_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT ,
    card_number VARCHAR(20) ,
    card_type VARCHAR(20) CHECK (card_type IN ('DEBIT','CREDIT')),
    expiry_date DATE ,
    cvv VARCHAR(4) ,
    FOREIGN KEY (account_id) REFERENCES Account(account_id)
);

CREATE TABLE ATM_Machine (
    atm_id INT PRIMARY KEY AUTO_INCREMENT,
    location VARCHAR(100) ,
    bank_id INT,
    status VARCHAR(20) CHECK (status IN ('ACTIVE','INACTIVE','MAINTENANCE')),
    FOREIGN KEY (bank_id) REFERENCES Bank(bank_id)
);

CREATE TABLE Technician (
    technician_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) ,
    phone VARCHAR(20),
    email VARCHAR(100),
    specialization VARCHAR(100)
);

CREATE TABLE Transaction (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    atm_id INT ,
    card_id INT ,
    account_id INT ,
    transaction_type VARCHAR(20) CHECK (transaction_type IN ('WITHDRAWAL','DEPOSIT','BALANCE_INQUIRY','TRANSFER')),
    amount DECIMAL(12,2),
    transaction_date TIMESTAMP ,
    status VARCHAR(20) CHECK (status IN ('SUCCESS','FAILED','PENDING')),
    FOREIGN KEY (atm_id) REFERENCES ATM_Machine(atm_id),
    FOREIGN KEY (card_id) REFERENCES Card(card_id),
    FOREIGN KEY (account_id) REFERENCES Account(account_id)
);

CREATE TABLE Receipt (
    receipt_id INT PRIMARY KEY AUTO_INCREMENT,
    transaction_id INT ,
    receipt_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details VARCHAR(255),
    FOREIGN KEY (transaction_id) REFERENCES Transaction(transaction_id)
);

CREATE TABLE ATM_Maintenance (
    maintenance_id INT PRIMARY KEY AUTO_INCREMENT,
    atm_id INT ,
    technician_id INT ,
    maintenance_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    issue_report VARCHAR(255),
    FOREIGN KEY (atm_id) REFERENCES ATM_Machine(atm_id),
    FOREIGN KEY (technician_id) REFERENCES Technician(technician_id)
);


INSERT INTO Bank (bank_name, branch_name, address)
VALUES 
('State Bank of India', 'Hyderabad Main', 'Hyderabad, Telangana'),
('HDFC Bank', 'Mumbai HQ', 'Mumbai, Maharashtra'),
('ICICI Bank', 'Delhi Connaught Place', 'Delhi, India'),
('Axis Bank', 'Chennai T Nagar', 'Chennai, Tamil Nadu'),
('Punjab National Bank', 'Kolkata Central', 'Kolkata, West Bengal');

INSERT INTO Customer (name, phone, email, address, bank_id)
VALUES
('Ravi Kumar', '9876543210', 'ravi@example.com', 'Hyderabad', 1),
('Priya Sharma', '9123456780', 'priya@example.com', 'Mumbai', 2),
('Arjun Mehta', '9001234567', 'arjun@example.com', 'Delhi', 3),
('Neha Verma', '9012345678', 'neha@example.com', 'Chennai', 4),
('Karan Singh', '9023456789', 'karan@example.com', 'Kolkata', 5);


INSERT INTO Account (customer_id, account_number, account_type, balance)
VALUES
(1, 'SBI123456789', 'SAVINGS', 50000.00),
(2, 'HDFC987654321', 'CURRENT', 120000.00),
(3, 'ICICI123987654', 'SAVINGS', 75000.00),
(4, 'AXIS456123789', 'CURRENT', 250000.00),
(5, 'PNB789654123', 'SAVINGS', 90000.00);


INSERT INTO Card (account_id, card_number, card_type, expiry_date, cvv)
VALUES
(1, '4111111111111111', 'DEBIT', '2027-12-31', '123'),
(2, '5500000000000004', 'CREDIT', '2026-06-30', '456'),
(3, '4000123412341234', 'DEBIT', '2028-03-31', '321'),
(4, '5100123412341234', 'DEBIT', '2027-09-30', '654'),
(5, '6011123412341234', 'CREDIT', '2029-01-31', '987');


INSERT INTO ATM_Machine (location, bank_id, status)
VALUES
('Hyderabad - Ameerpet', 1, 'ACTIVE'),
('Mumbai - Andheri', 2, 'ACTIVE'),
('Delhi - CP Metro', 3, 'ACTIVE'),
('Chennai - T Nagar Mall', 4, 'ACTIVE'),
('Kolkata - Park Street', 5, 'ACTIVE');

INSERT INTO Technician (name, phone, email, specialization)
VALUES
('Suresh Reddy', '9000000001', 'suresh.tech@example.com', 'ATM Hardware'),
('Anita Gupta', '9000000002', 'anita.tech@example.com', 'ATM Software'),
('Vikram Nair', '9000000003', 'vikram.tech@example.com', 'Networking'),
('Deepa Rao', '9000000004', 'deepa.tech@example.com', 'Cash Dispenser'),
('Rohan Das', '9000000005', 'rohan.tech@example.com', 'Software & Security');

INSERT INTO Transaction (atm_id, card_id, account_id, transaction_type, amount, status)
VALUES
(1, 1, 1, 'WITHDRAWAL', 2000.00, 'SUCCESS'),
(2, 2, 2, 'DEPOSIT', 5000.00, 'SUCCESS'),
(3, 3, 3, 'WITHDRAWAL', 10000.00, 'SUCCESS'),
(4, 4, 4, 'BALANCE_INQUIRY', NULL, 'SUCCESS'),
(5, 5, 5, 'TRANSFER', 15000.00, 'FAILED');


INSERT INTO Receipt (transaction_id, details)
VALUES
(1, 'Withdrawal of ₹2000 from SBI Ameerpet ATM'),
(2, 'Deposit of ₹5000 at HDFC Andheri ATM'),
(3, 'Withdrawal of ₹10000 from ICICI CP ATM'),
(4, 'Balance inquiry at Axis T Nagar ATM'),
(5, 'Transfer of ₹15000 failed at PNB Park Street ATM');

INSERT INTO ATM_Maintenance (atm_id, technician_id, issue_report)
VALUES
(1, 1, 'Cash dispenser error fixed'),
(2, 2, 'Software upgrade completed'),
(3, 3, 'Network connectivity fixed'),
(4, 4, 'Cash dispenser jam cleared'),
(5, 5, 'Security patch update completed');

select * from Receipt;
select * from Customer;
select * from Transaction where amount <5000;
select * from Transaction where status = "FAILED";
select name,phone from Customer;
select phone from Customer where name = 'Ravi Kumar';
select name from Customer where  address = 'Hyderabad';
select specialization from Technician where name ='suresh Reddy';
select account_number,balance from Account;
select* from Transaction where amount >5000;



