-- Create the SHIPSMART database
CREATE DATABASE smartship_db;
USE smartship_db;

-- SUPPLEMENTARY TABLES FOR FUTURE PHASES
CREATE TABLE logs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    event_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    level VARCHAR(10),
    logger VARCHAR(255),
    message TEXT,
    thread VARCHAR(255),
    action VARCHAR(100)  -- Column that specifies the action that occurred in the system; For filtering logs
);

-- PHASE 1: USER AUTHENTICATION
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(15),
    password_hash VARCHAR(255) NOT NULL,
    role ENUM('Admin','Customer','Driver','Clerk') DEFAULT 'Customer', -- USER ROLES
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);





