-- database for grocery store
-- import this file in phpmyadmin (database name: Mystore)
-- demo user login -> username: demo_user  password: demo123

create database if not exists Mystore;
use Mystore;

-- categories table
create table categories (
  category_id int(11) not null auto_increment primary key,
  category_title varchar(100) not null
);

-- brands table
create table brands (
  brand_id int(11) not null auto_increment primary key,
  brand_title varchar(100) not null
);

-- products table
create table products (
  product_id int(11) not null auto_increment primary key,
  product_title varchar(100) not null,
  product_description varchar(255) not null,
  product_keywords varchar(255) not null,
  categories_id int(11) not null,
  brand_id int(11) not null,
  product_image1 varchar(255) not null,
  product_image2 varchar(255) not null,
  product_image3 varchar(255) not null,
  product_price varchar(100) not null,
  date timestamp not null default current_timestamp,
  status varchar(100) not null
);

-- cart table
create table cart_details (
  product_id int(11) not null,
  ip_address varchar(255) not null,
  quantity int(11) not null
);

-- users table
create table user_table (
  user_id int(11) not null auto_increment primary key,
  username varchar(100) not null,
  user_email varchar(100) not null,
  user_password varchar(255) not null,
  user_image varchar(255) not null,
  user_ip varchar(100) not null,
  user_address varchar(255) not null,
  user_mobile varchar(20) not null
);

-- orders table
create table user_orders (
  order_id int(11) not null auto_increment primary key,
  user_id int(11) not null,
  amount_due int(11) not null,
  invoice_number int(11) not null,
  total_products int(11) not null,
  order_date timestamp not null default current_timestamp,
  order_status varchar(100) not null
);

-- pending orders table
create table orders_pending (
  order_id int(11) not null auto_increment primary key,
  user_id int(11) not null,
  invoice_number int(11) not null,
  product_id int(11) not null,
  quantity int(11) not null,
  order_status varchar(100) not null
);

-- payments table
create table user_payments (
  payment_id int(11) not null auto_increment primary key,
  order_id int(11) not null,
  invoice_number int(11) not null,
  amount int(11) not null,
  payment_mode varchar(255) not null,
  date timestamp not null default current_timestamp
);


-- sample data

insert into categories (category_title) values ('Fruits');
insert into categories (category_title) values ('Vegetables');

insert into brands (brand_title) values ('Fresh Farm');
insert into brands (brand_title) values ('Green Valley');
insert into brands (brand_title) values ('Sunny Orchard');

insert into products (product_title,product_description,product_keywords,categories_id,brand_id,
product_image1,product_image2,product_image3,product_price,status) values
('Mango','Sweet and juicy mangoes, picked fresh every week','mango, fruit, fresh, sweet',1,3,
'000321109.webp','Mangos_cut_web.png','mango_yum.jpeg','6','true');

insert into products (product_title,product_description,product_keywords,categories_id,brand_id,
product_image1,product_image2,product_image3,product_price,status) values
('Green Apple','Crisp green apples, great for snacks and salads','apple, green apple, fruit, fresh',1,1,
'appple.webp','images.jpeg','Apples_cut_web.png','4','true');

insert into products (product_title,product_description,product_keywords,categories_id,brand_id,
product_image1,product_image2,product_image3,product_price,status) values
('Lemon','Fresh lemons for drinks, cooking and baking','lemon, fruit, citrus, fresh',1,2,
'commodity-lemon.jpeg','images (1).jpeg','download (1).jpeg','3','true');

insert into products (product_title,product_description,product_keywords,categories_id,brand_id,
product_image1,product_image2,product_image3,product_price,status) values
('Capsicum','Green bell peppers, fresh from the farm','capsicum, bell pepper, vegetable, green',2,2,
'capcii.jpeg','capsi.jpeg','cap.jpeg','5','true');

insert into products (product_title,product_description,product_keywords,categories_id,brand_id,
product_image1,product_image2,product_image3,product_price,status) values
('Carrots','Crunchy carrots, full of vitamins','carrot, carrots, vegetable, fresh',2,1,
'carrots.jpeg','carrotsss.jpeg','download.jpeg','2','true');

insert into user_table (username,user_email,user_password,user_image,user_ip,user_address,user_mobile) values
('demo_user','demo@example.com','$2y$10$DgQFdo7Hnnj9yO3Czr10gu1GkWG4/Ag.tyYTcOhIixZcVIXe4Z9aO','',
'127.0.0.1','123 Demo Street','0000000000');
