CREATE DATABASE Hospital_dp;
USE Hospital_dp;
CREATE TABLE Department(
    Department_ID INT PRIMARY KEY,
    Department_name VARCHAR(50)
);
CREATE TABLE Doctor(
    Doctor_ID INT PRIMARY KEY,
    Doctor_name VARCHAR(50) NOT NULL,
    Spciality VARCHAR(50),
    Department_id INT,
    FOREIGN KEY(Department_ID) REFERENCES Department(Department_ID)
);

CREATE TABLE Appointment(
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    pat_id INT NOT NULL,
    doc_id INT NOT NULL,
    appointment_date DATE NOT NULL,
    FOREIGN KEY (pat_id) REFERENCES Patient(Patient_ID),
    FOREIGN KEY (doc_id) REFERENCES Doctor(Doctor_ID)
);

CREATE TABLE Medical_Record (
    rec_id INT PRIMARY KEY AUTO_INCREMENT,
    pat_id INT NOT NULL UNIQUE,
    rec_date TIMESTAMP NOT NULL,
    blood_group VARCHAR(5),
    allergies VARCHAR(255),
    FOREIGN KEY (pat_id) REFERENCES Patient(Patient_ID)
);

CREATE DATABASE Library_managment;
USE Library_managment;
CREATE TABLE Member(
    Member_ID INT PRIMARY KEY AUTO_INCREMENT,
    Member_name VARCHAR(100) NOT NULL,
    gender VARCHAR(50) NOT NULL,
    Phone VARCHAR(10),
    City VARCHAR(10)
);
CREATE TABLE Member_Card(
    Card_ID INT PRIMARY KEY AUTO_INCREMENT,
    Expirey_date DATE,
    Issue_date DATE,
    Fee DECIMAL(10,2),
    member_ID INT UNIQUE,
    FOREIGN KEY(Card_ID) REFERENCES Member(Member_ID)
);
CREATE TABLE Publisher(
    Publisher_ID INT PRIMARY KEY,
    Publisher_name VARCHAR(100) NOT NULL
);
CREATE TABLE book(
    book_ID int PRIMARY KEY AUTO_INCREMENT,
    book_name VARCHAR(100) NOT NULL,
    Number_of_Copies INT,
    Publisher_ID INT,
    FOREIGN KEY(Publisher_ID) REFERENCES Publisher(Publisher_ID)
);
CREATE TABLE borrows(
    borrows_ID INT PRIMARY KEY AUTO_INCREMENT,
    book_ID INT,
    borrowing_date DATE,
    Return_ID INT,
    Member_ID INT,
    FOREIGN KEY(book_ID) REFERENCES book(book_ID),
    FOREIGN KEY(Member_ID) REFERENCES Member(Member_ID)
);
DESC borrows;
