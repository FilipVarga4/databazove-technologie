CREATE DATABASE IF NOT EXISTS amazonbooks_gold;
USE amazonbooks_gold;

CREATE TABLE dim_user (
    user_id INT PRIMARY KEY,
    first_name VARCHAR(45),
    last_name VARCHAR(45),
    age INT,
    age_group VARCHAR(10),
    gender VARCHAR(10),
    occupation VARCHAR(50),
    education_level VARCHAR(50)
);

CREATE TABLE dim_book (
    isbn VARCHAR(30) PRIMARY KEY,
    title VARCHAR(255),
    author VARCHAR(255),
    release_year INT,
    publisher VARCHAR(255)
);

CREATE TABLE dim_date (
    date_id INT PRIMARY KEY,
    full_date DATE,
    day INT,
    month INT,
    month_name VARCHAR(20),
    quarter INT,
    year INT,
    day_of_week INT,
    day_name VARCHAR(20)
);

CREATE TABLE dim_time (
    time_id INT PRIMARY KEY,
    full_time TIME,
    hour INT,
    minute INT,
    second INT,
    time_of_day VARCHAR(20)
);

CREATE TABLE fact_rating (
    rating_id INT PRIMARY KEY,
    user_id INT NOT NULL,
    isbn VARCHAR(30) NOT NULL,
    date_id INT NOT NULL,
    time_id INT NOT NULL,
    rating INT NOT NULL,
    book_rating_count INT,
    rating_percentage INT,
    FOREIGN KEY (user_id) REFERENCES dim_user(user_id),
    FOREIGN KEY (isbn) REFERENCES dim_book(isbn),
    FOREIGN KEY (date_id) REFERENCES dim_date(date_id),
    FOREIGN KEY (time_id) REFERENCES dim_time(time_id)
);
