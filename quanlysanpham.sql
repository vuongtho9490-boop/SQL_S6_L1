create database QuanLySanPham;
use QuanLySanPham;

create table categories(
category_id int(10) primary key auto_increment,
category varchar (255) not null
);
create table products(
product_id int (10) primary key auto_increment,
product_name varchar(255) not null,
price double not null,
category_id int,
foreign key (category_id) references categories(category_id)
);

insert into categories(category)
values
      ('sach'),
      ('dien thoai'),
      ('do dung hoc tap');
insert into products(product_name,price,category_id)
values
      ('toan',30000,1),
      ('iphone',1000000,2),
      ('but bi',2000,3);
     
update products
set price = 20000
where product_id = 1;

delete from products 
where product_id = 2;

select * from products
order by price desc;

select
      c.category_id,
      c.category,
      count(p.product_id) as so_luong_san_pham
from categories c    
left join products p on c.category_id = p.category_id   
group by c.category_id,c.category;
      
	

      

      
      





