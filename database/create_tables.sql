create table customers(
    customer_id int primary key auto_increment,
    first_name varchar(50) not null,
    last_name varchar(50),
    email varchar(100) not null unique,
    phone varchar(20),
    address varchar(255) 
);

create table categories(
    category_id int primary key auto_increment,
    category_name varchar(100) not null unique,
    description varchar(255) 
);