create database online_course_platform;
use online_course_platform;
create table Category (
    category_id INT primary key,
    name varchar(100) NOT NULL
);
create table User(
user_id INT primary key,
name varchar(100) NOT NULL,
email varchar(100) NOT NULL UNIQUE,
role varchar(100) NOT NULL CHECK(role IN('student','instructor'))
);
create table Course(
course_id INT primary key,
title varchar (100) NOT NULL,
price decimal(7,2) NOT NULL,
category_id INT NOT NULL,
user_id INT NOT NULL,
foreign key(category_id)
references Category(category_id),
foreign key(user_id)
references User(user_id)
);
create table Enrollment(
user_id INT NOT NULL,
course_id INT NOT NULL,
enrollment_date date NOT NULL,
completion_percentage INT NOT NULL default 0 CHECK(completion_percentage BETWEEN 0 AND 100),
primary key(user_id,course_id),
foreign key(user_id)
references User(user_id),
foreign key(course_id)
references Course(course_id)
);