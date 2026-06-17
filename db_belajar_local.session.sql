insert into products(id,name, description, price, quantity)
values('p0001', 'mie ayam ceker', 'mie ayam ceker behh sedapp', 10000, 2);

-- insert multiple data
insert into products(id,name, description, price, quantity)
values	('p0001', 'mie ayam ceker', 'mie ayam ceker behh sedapp', 10000, 2),
		('p0002', 'mie ayam pentol', 'mie ayam pentol ndaging cikk', 10000, 1),
		('p0003', 'pangsit mie', 'pangsit gurih banget anjayy', 12000, 1);

-- update data berdasarkan id dan create_at
update products
set id = 'p0004'
where id = 'p0001' and create_at::text

-- update data berdasarkan id dan create_at dengan cast basic orace atau mysql
update products 
set id = 'p0004'
where cast(create_at as text) like '2026-06-14 16:52:31%' and id = 'p0001';

-- update data berdasarkan id basic postgreSQl menggunakan tanda syntax ::
update products
set id = 'p0004'
where create_at::text like '2026-06-14 16:52:31%' and id = 'p0001';

update products
set name = 'bakso jumbo',
	description = 'bakso super jumbo besar dan ndaging poll cik'
where id = 'p0004';

select id, name, description, price from products;

alter table products
	add primary key(id);

create type category_product as enum('makanan', 'minuman', 'lain-lain');

alter table products 
	add column category category_product;

select * from products;

alter table products 
	drop column category;

alter table products 
add column category category_product

update products
set category = 'makanan'
where category is null

alter table products
alter column category set not null;

update products
set price = price + 5000
where category = 'makanan';


