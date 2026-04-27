create database books_managementdb;
-- drop database books_managementdb;
use books_managementdb;

create table authors(
 id int primary key auto_increment,
 full_name varchar (255) not null, 
 birth_year date not null, 
 nationality varchar(255) not null 
);

create table books(
	id int primary key auto_increment,
    book_name varchar (255) not null,
    category varchar(255) not null,
    author_id int not null,
    price decimal (18,2) not null default 0 check(price > 0),
    publish_year date not null
);

create table customers(
	id int primary key auto_increment,
    full_name varchar (255) not null,
    email varchar (255) not null unique,
    phone varchar (15) not null unique,
    registration_date timestamp default current_timestamp
);

insert into authors(full_name, nationality, birth_year  ) values
('Nguyễn Nhật Ánh', 'Việt Nam', '1955-05-07'),
('Agatha Christie', 'Anh', '1890-09-15'),
('Dale Carnegie', 'Mỹ', '1888-11-24');

insert into books(book_name, category, price, publish_year, author_id) values
('Mắt Biếc', 'Văn học', 85000, '1990-01-01', 1),
('Cho Tôi Xin Một Vé Đi Tuổi Thơ', 'Văn học', 90000, '2008-01-01', 1),

('Án Mạng Trên Chuyến Tàu Phương Đông', 'Trinh thám', 120000, '1934-01-01', 2),
('Vụ Án Bí Ẩn Ở Styles', 'Trinh thám', 110000, '1920-01-01', 2),
('Cái Chết Trên Sông Nile', 'Trinh thám', 115000, '1937-01-01', 2),

('Đắc Nhân Tâm', 'Kỹ năng', 100000, '1936-01-01', 3),
('Quẳng Gánh Lo Đi Và Vui Sống', 'Kỹ năng', 95000, '1948-01-01', 3),

('Tư Duy Nhanh Và Chậm', 'Kỹ năng', 130000, '2011-01-01', 3);


insert into customers (full_name, email, phone) values
('Nguyễn Văn A', 'a@gmail.com', '0901234567'),
('Trần Thị B', 'b@gmail.com', '0902345678'),
('Lê Văn C', 'c@gmail.com', '0903456789'),
('Phạm Thị D', 'd@gmail.com', '0904567890'),
('Hoàng Văn E', 'e@gmail.com', '0905678901');

-- insert into customers (full_name, email, phone) values
-- ('Nguyễn Văn A', 'a@gmail.com', '0901234567');
-- vi email da co rang buoc unique nen khong the them 1 khach hang co cung email duoc 

select * from books
where category = 'Trinh thám';

select * from customers
where email like '%gmail%'; -- dung like de tim kiem du lieu mau trong bang su dung % de phan biet vi tri

select * from books
order by price desc 
limit 3;

update books
set price = price * 0.9
where  id > 0 and publish_year < '2020-01-01' ;