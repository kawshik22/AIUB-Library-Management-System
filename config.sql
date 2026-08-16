-- AIUB Library Management System database schema
-- University-oriented customization: Department, Semester, Student Number
CREATE DATABASE IF NOT EXISTS aiub_library;
USE aiub_library;

CREATE TABLE IF NOT EXISTS LIB_USERS (
    USERNAME varchar(20) NOT NULL UNIQUE KEY,
    PASSWORD varchar(64) NOT NULL
);

-- Demo administrator account:
-- Username: admin
-- Password: admin123
INSERT IGNORE INTO LIB_USERS VALUES(
    'admin',
    '240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9'
);

CREATE TABLE IF NOT EXISTS BOOKS (
    BOOK_ID int NOT NULL PRIMARY KEY,
    BOOK_NAME varchar(100) NOT NULL UNIQUE KEY,
    AUTHOR_NAME varchar(100) NOT NULL,
    BOOK_PRICE int,
    QTY int DEFAULT 1
);

CREATE TABLE IF NOT EXISTS ISSUED_BOOKS (
    STUDENT_ID int NOT NULL,
    STUDENT_NAME varchar(100) NOT NULL,
    DEPARTMENT varchar(100) NOT NULL,
    SEMESTER varchar(30) NOT NULL,
    STUDENT_NUMBER int NOT NULL,
    BOOK_ID int NOT NULL,
    BOOK_PRICE int,
    ISSUE_DATE date NOT NULL,
    RETURN_DATE date,
    FINE int DEFAULT 0
);

CREATE TABLE IF NOT EXISTS TELEBOT (
    STUDENT_ID bigint NOT NULL PRIMARY KEY
);
