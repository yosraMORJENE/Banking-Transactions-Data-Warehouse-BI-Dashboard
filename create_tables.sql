CREATE TABLE dim_time (
    time_id SERIAL PRIMARY KEY,
    trans_date TIMESTAMP NOT NULL UNIQUE,
    day INT,
    month INT,
    year INT,
    weekday VARCHAR(10)
);


-- CUSTOMER DIMENSION
CREATE TABLE dim_customer (
    customer_id SERIAL PRIMARY KEY,
    age INT,
    gender VARCHAR(10),
    occupation VARCHAR(100),
    income NUMERIC(12,2)
);

-- MERCHANT DIMENSION
CREATE TABLE dim_merchant (
    merchant_id SERIAL PRIMARY KEY,
    merchant_name VARCHAR(150),
    category VARCHAR(50)
);

-- LOCATION DIMENSION
CREATE TABLE dim_location (
    location_id SERIAL PRIMARY KEY,
    city VARCHAR(50),
    country VARCHAR(50)
);

-- PAYMENT METHOD DIMENSION
CREATE TABLE dim_payment_method (
    payment_method_id SERIAL PRIMARY KEY,
    payment_method VARCHAR(50)
);

-- TRANSACTION TYPE DIMENSION
CREATE TABLE dim_transaction_type (
    transaction_type_id SERIAL PRIMARY KEY,
    transaction_type VARCHAR(20)
);

-- TRANSACTION STATUS DIMENSION
CREATE TABLE dim_transaction_status (
    transaction_status_id SERIAL PRIMARY KEY,
    transaction_status VARCHAR(20),
    fraud_flag BOOLEAN,
    discount_applied BOOLEAN
);

-- FACT TABLE
CREATE TABLE fact_transactions (
    fact_id SERIAL PRIMARY KEY,
    transaction_id UUID NOT NULL,
    transaction_amount NUMERIC(12,2),
    account_balance NUMERIC(12,2),
    loyalty_points_earned INT,

    time_id INT REFERENCES dim_time(time_id),
    customer_id INT REFERENCES dim_customer(customer_id),
    merchant_id INT REFERENCES dim_merchant(merchant_id),
    location_id INT REFERENCES dim_location(location_id),
    payment_method_id INT REFERENCES dim_payment_method(payment_method_id),
    transaction_type_id INT REFERENCES dim_transaction_type(transaction_type_id),
    transaction_status_id INT REFERENCES dim_transaction_status(transaction_status_id)
);
