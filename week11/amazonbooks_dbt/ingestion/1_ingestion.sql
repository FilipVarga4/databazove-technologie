\set ON_ERROR_STOP on
\encoding UTF8

CREATE SCHEMA IF NOT EXISTS bronze;

CREATE TABLE IF NOT EXISTS bronze.occupations (
    occupationid TEXT,
    name TEXT,
    _source_file TEXT DEFAULT 'occupations.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.education_levels (
    educationid TEXT,
    name TEXT,
    _source_file TEXT DEFAULT 'education_levels.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.users (
    userid TEXT,
    fname TEXT,
    lname TEXT,
    age TEXT,
    gender TEXT,
    occupationid TEXT,
    educationid TEXT,
    _source_file TEXT DEFAULT 'users.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.books (
    isbn TEXT,
    title TEXT,
    author TEXT,
    year TEXT,
    publisher TEXT,
    _source_file TEXT DEFAULT 'books.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.ratings (
    ratingid SERIAL PRIMARY KEY,
    isbn TEXT,
    userid TEXT,
    rating TEXT,
    datetime TEXT,
    _source_file TEXT DEFAULT 'ratings.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

BEGIN;

TRUNCATE TABLE
    bronze.ratings,
    bronze.books,
    bronze.users,
    bronze.education_levels,
    bronze.occupations
RESTART IDENTITY;

\copy bronze.occupations (occupationid, name) FROM 'data/occupations.csv' WITH (FORMAT CSV, HEADER TRUE, ENCODING 'UTF8');
\copy bronze.education_levels (educationid, name) FROM 'data/education_levels.csv' WITH (FORMAT CSV, HEADER TRUE, ENCODING 'UTF8');
\copy bronze.users (userid, fname, lname, age, gender, occupationid, educationid) FROM 'data/users.csv' WITH (FORMAT CSV, HEADER TRUE, ENCODING 'UTF8');
\copy bronze.books (isbn, title, author, year, publisher) FROM 'data/books.csv' WITH (FORMAT CSV, HEADER TRUE, ENCODING 'LATIN1');
\copy bronze.ratings (isbn, userid, rating, datetime) FROM 'data/ratings.csv' WITH (FORMAT CSV, HEADER TRUE, ENCODING 'UTF8');

COMMIT;
