-- Active: 1764065393659@@127.0.0.1@5432@onlinecourse
CREATE TABLE Roles(
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL
);

CREATE TABLE Users (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NUll,
    password VARCHAR(255) NOT NULL,
    role_id INT REFERENCES Roles(id)
);

CREATE TABLE Categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL
);

CREATE TABLE Courses (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(10,2),
    create_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    category_id INT REFERENCES Categories(id)
);

CREATE TABLE Enrollments (
    id SERIAL PRIMARY KEY,
    user_id INT REFERENCES Users(id),
    course_id INT REFERENCES Courses(id),
    enrolled_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Payments (
    id SERIAL PRIMARY KEY,
    user_id INT REFERENCES Users(id),
    amount NUMERIC(10, 2) NOT NULL,
    paid_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Lectures (
    id SERIAL PRIMARY KEY,
    course_id INT REFERENCES Courses(id),
    title VARCHAR(255) NOT NULL,
    content TEXT,
    create_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO Roles (name) VALUES
('Administrator'),
('Uqituvchi'),
('Talaba');

INSERT INTO Users (full_name, password, role_id) VALUES
('Ali Ahmedov', 'parol123', 1), 
('Vazifa Qodirov', 'parol456', 2), 
('Samar Ahmadova', 'parol789', 3); 

INSERT INTO Categories (name) VALUES
('Dasturlash'),
('Dizayn'),
('Biznes');

INSERT INTO Courses (title, description, price, create_at, category_id) VALUES
('Python asoslari', 'Python dasturlash tili bilan tanishing.', 100.00, DEFAULT, 1),
('Veb dizayn ', 'Veb dizayn va rivojlantirish .', 150.00, DEFAULT, 2),
('Biznes strategiyalari', 'Zamonaviy biznes uchun samarali strategiyalar.', 200.00, DEFAULT, 3);

INSERT INTO Enrollments (user_id, course_id, enrolled_at) VALUES
(3, 1, DEFAULT), 
(2, 2, DEFAULT), 
(3, 2, DEFAULT); 


INSERT INTO Payments (user_id, amount, paid_at) VALUES
(3, 100.00, DEFAULT), 
(2, 150.00, DEFAULT); 

INSERT INTO Lectures (course_id, title, content, create_at) VALUES
(1, 'Python asoslari', 'Python dasturlash tushunchalariga kirish.', DEFAULT),
(1, 'Malumot turlari', 'Python malumot turlarini tushunish.', DEFAULT),
(2, 'Veb dizayn asoslari', 'Veb dizayn asoslariga kirish.', DEFAULT),
(2, 'HTML va CSS asoslari', 'HTML va CSS asoslarini urganing.', DEFAULT);


SELECT 
    u.id AS user_id,
    u.full_name AS user_name,
    r.name AS role_name,
    c.title AS course_title,
    e.enrolled_at AS enrollment_date
FROM Users u
INNER JOIN Roles r ON u.role_id = r.id
INNER JOIN Enrollments e ON u.id = e.user_id
INNER JOIN Courses c ON e.course_id = c.id;