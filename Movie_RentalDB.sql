CREATE DATABASE movie_rental_db;
USE movie_rental_db;

-- Create the customers table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    address VARCHAR(100),
    phone_number VARCHAR(20),
    email VARCHAR(100) UNIQUE
);

-- Create the movies table
CREATE TABLE movies (
    movie_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    director VARCHAR(100),
    genre VARCHAR(50),
    release_year INT,
    available_copies INT DEFAULT 1
);

-- Create the rentals table
CREATE TABLE rentals (
    rental_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    movie_id INT,
    rental_date DATE NOT NULL,
    due_date DATE,
    return_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id)
);

-- Insert sample data into customers
INSERT INTO customers (first_name, last_name, address, phone_number, email) VALUES
('John', 'Doe', '123 Main St', '555-1234', 'john.doe@email.com'),
('Jane', 'Smith', '456 Oak Ave', '555-5678', 'jane.smith@email.com');

-- Insert sample data into movies
INSERT INTO movies (title, director, genre, release_year, available_copies) VALUES
('The Matrix', 'Lana Wachowski', 'Sci-Fi', 1999, 5),
('Inception', 'Christopher Nolan', 'Sci-Fi', 2010, 3),
('The Godfather', 'Francis Ford Coppola', 'Crime', 1972, 2);

-- Insert sample data into rentals
INSERT INTO rentals (customer_id, movie_id, rental_date, due_date, return_date) VALUES
(1, 1, '2025-09-15', '2025-09-22', '2025-09-20'),
(2, 2, '2025-09-16', '2025-09-23', NULL);
