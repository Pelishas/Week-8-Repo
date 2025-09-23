-- Library Management System Database

CREATE DATABASE library_management_system;
USE library_management_system;

-- Authors table
CREATE TABLE authors (
    author_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    birth_date DATE
);

-- Categories table
CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(50) NOT NULL UNIQUE,
    description TEXT
);

-- Books table
CREATE TABLE books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    isbn VARCHAR(13) UNIQUE NOT NULL,
    publication_year YEAR,
    copies_available INT NOT NULL DEFAULT 0,
    category_id INT NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

-- Book-Author junction table (Many-to-Many relationship)
CREATE TABLE book_authors (
    book_id INT,
    author_id INT,
    PRIMARY KEY (book_id, author_id),
    FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE,
    FOREIGN KEY (author_id) REFERENCES authors(author_id) ON DELETE CASCADE
);

-- Members table
CREATE TABLE members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    address TEXT,
    membership_date DATE NOT NULL DEFAULT (CURRENT_DATE)
);

-- Member profiles table (One-to-One relationship)
CREATE TABLE member_profiles (
    profile_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT UNIQUE NOT NULL,
    preferred_genre VARCHAR(50),
    reading_level VARCHAR(20),
    notes TEXT,
    FOREIGN KEY (member_id) REFERENCES members(member_id) ON DELETE CASCADE
);

-- Loans table (One-to-Many relationship: Member can have many loans)
CREATE TABLE loans (
    loan_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    loan_date DATE NOT NULL DEFAULT (CURRENT_DATE),
    due_date DATE NOT NULL,
    return_date DATE,
    fine_amount DECIMAL(10,2) DEFAULT 0.00,
    FOREIGN KEY (member_id) REFERENCES members(member_id),
    FOREIGN KEY (book_id) REFERENCES books(book_id)
);

select * from authors;
INSERT INTO authors (author_id, first_name, last_name, email, birth_date)
VALUES (1975, 'Ken', 'Walibora', 'kenwalibora@gmail.com', '1975-01-01'),
	   (1965,'Jean','Craighead', 'jeancraig@gmail.com', '1965-11-07'),
       (2019, 'Judith','Viorst','judithviorst@gmail.com', '1985-02-02'),
       (2012, "Karen", 'Smith', 'carensmith@gmail.com', '1989-03-24');


select *from categories;
INSERT INTO categories (category_id, category_name, description)
VALUES ('06', 'Love', 'Romantic Scenes'),
	   ('02', 'Drama', 'Funny and Entertaining'),
       ('03', 'Action', 'Fights and Thriling Fist'),
       ('04', "Children", "Animation and Cartoons"),
       ('05', 'Horror', 'Terifying Scenes, Makes your Heart Race.')


elect *from books;
INSERT INTO books(book_id, title, isbn, publication_year, copies_available, category_id)
VALUES ('0001','Damu Nyeusi', '0000001', '2016', '100','02'),
	   ('0002', 'My Side of the Mountain', '0000002','50', '200', '06'),
       ('0003', 'The Raven','0000003', '2013', '70','03'),
       ('0004', 'The Call of the Wild', '0000004', '2016', '100', '06');
       

select *from book_authors;
INSERT INTO book_authors (book_id, author_id)
VALUES ('0001', '1975'),
       ('0002', '1965'),
         ('0003', '2019'),
         ('0004', '2012');


 select *from members;
INSERT INTO members (member_id, first_name, last_name, email, phone, address, membership_date)
VALUES (2040, "Erick", "Doe", "erickdoe@gmail.com", '0724154674', '10620-Malindi', '2024-07-27');

INSERT INTO members (member_id, first_name, last_name, email, phone, address, membership_date)
VALUES (2041, 'John', 'Doe', 'johndoe@gmail.com', '0724154674', '10620-Malindi', '2024-09-27');

INSERT INTO members (member_id, first_name, last_name, email, phone, address, membership_date)
VALUES (2042, 'Rose', 'Faith', 'fei@gmail.com', '0710154675', '10620-Malindi', '2024-10-27');

select *from member_profiles;
INSERT INTO member_profiles (profile_id, member_id, preferred_genre, reading_level, notes)
VALUES (3010, 2040, 'Drama', 'Intermediate', 'Loves mystery novels'),
       (3011, 2041, 'Action', 'Advanced', 'Enjoys thrillers and adventures'),
       (3012, 2042, 'Children', 'Beginner', 'Prefers picture books and early readers');

    
select *from loans;
INSERT INTO loans (loan_id, member_id, book_id, loan_date, due_date, return_date, fine_amount)
VALUES (4010, 2040, '0001', '2024-10-01', '2024-10-15', NULL, 0.00),
       (4011, 2041, '0002', '2024-10-05', '2024-10-19', NULL, 0.00),
       (4012, 2042, '0003', '2024-10-07', '2024-10-21', NULL, 0.00);    


