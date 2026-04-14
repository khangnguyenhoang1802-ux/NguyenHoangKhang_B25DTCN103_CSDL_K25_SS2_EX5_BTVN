create database BTVN_SS2;

use BTVN_SS2;

-- EX5:
CREATE TABLE customer (
	customer_id INT PRIMARY KEY AUTO_INCREMENT,
	customer_name VARCHAR(100) NOT NULL,
	email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE wallet (
	wallet_id INT PRIMARY KEY AUTO_INCREMENT,
	customer_id INT NOT NULL,
	balance DECIMAL(10, 2) NOT NULL DEFAULT 0 CHECK (balance >= 0),
	FOREIGN KEY(customer_id) REFERENCES customer(customer_id)
);

CREATE TABLE transaction_history (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    wallet_id INT NOT NULL,
    transaction_type VARCHAR(20) NOT NULL,
    amount DECIMAL(15, 2) NOT NULL CHECK (amount > 0),
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) NOT NULL DEFAULT 'PENDING',
    FOREIGN KEY (wallet_id) REFERENCES wallet(wallet_id)
);