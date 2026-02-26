CREATE TABLE customers(
    id SERIAL PRIMARY KEY,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(255) unique NOT NULL,
    cust_created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
)

CREATE TABLE Accounts(
    id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(id) ON DELETE CASCADE,
    account_type varchar(50) NOT NULL,
    balance NUMERIC(18,2) NOT NULL DEFAULT 0 CHECK(balance>=0),
    currency CHAR(3) NOT NULL DEFAULT 'USD',
    account_created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
)

CREATE TABLE transactions(
    id BIGSERIAL PRIMARY KEY,
    account_id INT NOT NULL REFERENCES Accounts(id) ON DELETE CASCADE,
    txn_type varchar(50) NOT NULL,
    amount NUMERIC(18,2) NOT NULL CHECK(amount>0),
    related_account_id INT NULL,
    status VARCHAR(20) NOT NULL DEFAULT "COMPLETED",
    txn_created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
)
