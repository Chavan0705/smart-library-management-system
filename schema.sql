-- ==========================================
-- STEP-BY-STEP MYSQL DATABASE SETUP SCRIPT
-- Project: Library Management System
-- ==========================================

-- STEP 1: Create the Database
-- Run this command to create a new database for the system if it does not already exist.
CREATE DATABASE IF NOT EXISTS library_db;

-- STEP 2: Select the Database
-- Tell MySQL to execute all subsequent table creation queries within the new database.
USE library_db;

-- STEP 3: Create the Users Table
-- This table stores members who can borrow books.
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    address TEXT
);

-- STEP 4: Create the Books Table
-- This table stores the library catalog details and current stock availability.
CREATE TABLE IF NOT EXISTS books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    author VARCHAR(150),
    isbn VARCHAR(20) UNIQUE,
    category VARCHAR(100),
    quantity INT NOT NULL DEFAULT 0
);

-- STEP 5: Create the Issued Books Table
-- This table maps checkout transactions between users and books.
-- It tracks dates, return status, and stores calculated fines.
CREATE TABLE IF NOT EXISTS issued_books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    book_id INT NOT NULL,
    issue_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE NULL,
    fine DECIMAL(10,2) DEFAULT 0.00,
    status VARCHAR(20) DEFAULT 'ISSUED', -- Either 'ISSUED' or 'RETURNED'
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (book_id) REFERENCES books(id) ON DELETE CASCADE
);

-- STEP 6: Create the Admin Table
-- Stores logins for library admin users. Passwords must be BCrypt hashed.
CREATE TABLE IF NOT EXISTS admin (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL
);

-- STEP 7: Seed Default Admin credentials
-- Inserts a default system administrator login.
-- Username: admin
-- Password: admin123 (BCrypt hashed string below)
INSERT INTO admin (username, password) 
SELECT 'admin', '$2a$10$Rt69FK5u6fv.D1EscyuJAO62.HdOYcPay9exPwdAPklfQUvD2tgnG'
WHERE NOT EXISTS (
    SELECT 1 FROM admin WHERE username = 'admin'
);
