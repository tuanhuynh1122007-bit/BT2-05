CREATE DATABASE baitap5_ss2;
USE baitap5_ss2;

CREATE TABLE Wallets (
    wallet_id INT PRIMARY KEY,
    user_id INT UNIQUE NOT NULL,
    balance DECIMAL(15, 2) NOT NULL DEFAULT 0,
    CONSTRAINT positive_balance CHECK (balance >= 0)
);

CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY,
    wallet_id INT NOT NULL,
    transaction_type VARCHAR(20) NOT NULL,
    amount DECIMAL(15, 2) NOT NULL,
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'SUCCESS',
    FOREIGN KEY (wallet_id) REFERENCES Wallets(wallet_id),
    CONSTRAINT positive_amount CHECK (amount > 0),
    CONSTRAINT valid_type CHECK (transaction_type IN ('DEPOSIT', 'WITHDRAW', 'PAYMENT'))
);

    