create database topshiriq;

\c topshiriq

create table customers  (
    id serial primary key,
    name varchar(100),
    phone varchar(20)
);

create table products (
    id serial primary key,
    products_name varchar(100),
    price Int
);

create table orders (
    id serial primary key,
    customer_id Int references customers(id) on delete cascade,
    product_id Int references products(id) on delete cascade,
    quantity Int
);

Insert into customers(name, phone) Values
('Ali', '998901112233'),
('Vali', '998912223344'),
('Lola', '998933334455'),
('Gulnora', '998944445566'),
('Sardor', '998955556677');

Insert into customers(products_name, price) Values
('telefon', '2000.000'),
('notebook', '5000.000'),
('kitob', '100.000'),
('klaviatura', '200.000'),
('sichqoncha', '500.000');

Insert Into orders(customer_id, product_id, quantity) Values
(1, 1, 2),
(2, 2, 1),
(3, 4, 5),
(1, 5, 3),
(5, 3, 1);

-- 2-uy ishi
create table Students(
    id serial primary key,
    name varchar(100)
);

create table Courses(
    id serial primary key,
    course_name varchar(100)
);

create table Enrollment(
    student_id Int references Students(id) on delete cascade,
    course_id Int references Course(id) on delete cascade,
    primary key(student_id, course_id)
);

Insert Into Students(name) Values
('Jasur'), ('Malika'), ('Aziza'), ('Otabek'), ('Kamola');

Insert Int Course(course_name) Values
('Matematika'), ('Ingliz tili'), ('Dasturlash'), ('Tarix'), ('Fizika');

Insert Int Enrollments(student_id, course_id) Values
(1, 3),
(1, 1),
(2, 2),
(3, 3),
(4, 5);
