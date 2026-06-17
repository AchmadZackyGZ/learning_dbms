insert into products(id,name, description, price, quantity)
values('p0001', 'mie ayam ceker', 'mie ayam ceker behh sedapp', 10000, 2);

insert into products(id,name, description, price, quantity)
values	('p0001', 'mie ayam ceker', 'mie ayam ceker behh sedapp', 10000, 2),
		('p0002', 'mie ayam pentol', 'mie ayam pentol ndaging cikk', 10000, 1),
		('p0003', 'pangsit mie', 'pangsit gurih banget anjayy', 12000, 1);

update products
set id = 'p0004'
where id = 'p0001' and create_at::text

update products 
set id = 'p0004'
where cast(create_at as text) like '2026-06-14 16:52:31%' and id = 'p0001';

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

insert into products(id, name, description, price, quantity, category)
values('p0009', 'esTeh', 'es teh yang segar banget', '3000', '2', 'minuman');

delete from products
where id = 'p0009';

select id as kode, name as nama, description as deskripsi, price as harga, quantity as jumlah, category as kateg
from products;

select 
	p.id as "kode barang",
	p.name as "nama barang",
	p.description as "dekripsi barang",
	p.price as "regone"
from products as p


insert into products (id, name, description, price, quantity, category)
values ('p0005', 'legen mambu', 'bikin tinggi derajat anda', 35000, 100, 'minuman'),
		('p0006', 'es degan', 'es degan dari degan yang berkualitas', 20000, 100, 'minuman');

select * from products
where price >= 10000 and price <= 20000;

select * from products as p
where p.price not between 0 and 20000;

select * from products as p
where category in ('makanan')
order by p.price asc, p.id desc;

select * from products
where price >= 0 and price <= 20000
order by price asc, id asc
limit 5 offset 2;

select 10 + 10 as hasil;

select id, name, price / 1000 as price_in_k
from products;

select * from products;

select id, name, power(price, 2) as price_in_power_2
from products;

select id, name, power(quantity, 2) as quantity_in_power_2
from products;

create table admin(
	id	serial	not null,
	first_name	varchar(100),
	last_name	varchar(100),
	primary key(id)
);

select * from admin;

drop table admin;

create sequence admin_number start 1;

create table admin (
	id	varchar(10) primary key not null default 'admin' || lpad(nextval('admin_number')::text, 3, '0'),
	first_name	varchar(100),
	last_name	varchar(100)
);

INSERT INTO admin (first_name, last_name) VALUES ('Budi', 'Santoso');
INSERT INTO admin (first_name, last_name) VALUES ('Siti', 'Aminah');

SELECT * FROM admin;
select * from products;

select currval('admin_number');


update products
set description = NULL
where id = 'p0002';


select id,category,
	case category
		when 'makanan' then 'enak'
		when 'minuman' then 'segar'
		else 'apa itu?'
	end as category_products
from products;

select id, price,
	case
		when price <= 15000 then 'murah banget'
		when price >= 15000 then 'mahal banget'
		else 'data gaada di database'
	end as index_kemahalan_harga
from products;

select id, name,
	case
		when description is null then 'kosong'
		else description
	end
from products;
	
select count(id) as total_barang 
from products
where category = 'makanan';

select avg(price) as "rata rata harga"
from products;

select
	name,
	price,
	avg(price) as harga_rata_rata
from products; 
group by price,name;

select price, count(id) as filter_barang_harga
from products
where price <= 15000
group by price;

-- solusi gunakan over() agar hasil nilai rata rata nya langsung ditaruh di sebelah kanan table nya

select
	id,
	name,
	price,
	avg(price) over() as rata_rata_keseluruhan
from products;

select
	category,
	avg(price) as "rata rata harga",
	min(price) as "harga terendah",
	max(price) as "harga tertinggi"
from products
group by category;

select
	category,
	count(id) as "total barang"
from products
group by category
having count(id) > 3;

select
	category,
	avg(price) as "rata rata harga",
	min(price) as "harga terendah",
	max(price) as "harga tertinggi"
from products
group by category
having avg(price) >= 15000;

create table customer (
	id	serial	not null,
	email	varchar(100) not null,
	first_name	varchar(100) not null,
	last_name	varchar(100) not null,
	primary key(id),
	constraint unique_email unique(email)
);

select * from customer;
select * from products;
select * from seller;

alter table products 
	add constraint price_check check (price > 1000);

alter table products
	add constraint quantity_check check (quantity >= 0);

create table seller (
	id	serial not null,
	name	varchar(100) not null,
	email	varchar(100) not null,
	primary key(id),
	constraint email_unique_seller unique (email)
);

insert into seller (name, email)
	values ('Toko egik', 'egik@gmail.com'),
			('toko jeki', 'jeki@gmail.com'),
			('toko rusdi', 'rusdi@gmail.com');

-- main logic nya adalah untuk index ialah ah (col-1, col-2, col-3) jadi (col-1), (col-1, col-2), (col-1, col-2, col-3)
-- jadi ketika kita memberi kondisi/where saya ingin kondisi nya untuk memunculkan data atau select data kan nah perlu digaris
-- bawah ii (bahwa jika kita men select data dengan column nya itu sebagai index maka query data nya lebih cepat daripada tanpa
-- index), jika kita memberi where/kondisi nya (col-1 || col-3) nah maka kita harus membuat index nya terlebih dahulu

create index id_name on seller(id, name);
create index id_name_email on seller(id, name, email);

select * from seller where id = 1;
select * from seller where id = 1 or name = 'Toko egik';
select * from seller where id = 1 or name = 'Toko egik';

select * from products
where name ilike('%mie%');

select * from products as p
where to_tsvector(p.name) @@ to_tsquery('mie');

select cfgname from pg_ts_config;

create index description_testing_index_pertama on products using gin(to_tsvector('indonesian', name));

select * from products
where name @@ to_tsquery('mie');

select * from products
where name @@ to_tsquery('mie | !bakso');

create table wishlist (
	id	serial	not null,
	id_reference varchar(10) not null,
	description text,
	primary key (id),
	constraint fk_wishlist_product foreign key (id_reference) references products (id)
);

select * from wishlist;
select * from customer;
select * from products;
select * from seller;

alter table customer
	add column id_customer int;

alter table customer
	drop column id_customer;

alter table wishlist
	add column id_customer int;

alter table wishlist
	add constraint fk_wishlist_customer foreign key (id_customer) references customer (id);

insert into wishlist (id_reference, description)
	values ('p0001', 'mie ayam kesukaan gwe nyeker'),
			('p0009', 'minuman favorit es teh segar'),
			('p0004', 'makanan penutup');

select * from wishlist;


alter table wishlist
	drop constraint fk_wishlist_product;

alter table wishlist
	add constraint fk_wishlist_product foreign key (id_reference) references (id)
	on delete cascade on update cascade;

select * from wishlist as w
join products as p on w.id_reference = p.id;

select p.id, p.name, p.description, p.price
from products as p
join wishlist as w on p.id = w.id_reference ;

select p.id, p.name, w.description, p.price
from wishlist as w
join products as p on p.id = w.id_reference;

select p.id, p.name, p.description, p.price, w.description as "deskripsi user", count(p.id) over() as "total seluruh products"
from wishlist as w
join products as p on w.id_reference = p.id
group by p.id, w.description;

select * from wishlist;
select * from customer;
select * from products;
select * from seller;

insert into customer (email, first_name, last_name)
	values ('zacky@gmail.com', 'achmad', 'zacky'),
			('ilham@gmail.com', 'nurrudin', 'rusdi'),
			('andi@gmail.com', 'andi', 'alfin'),
			('egik@gmail.com', 'gan', 'egik');

update wishlist
set id_customer = 1
where id in (1, 2)

update wishlist
set id_customer = 4
where id = 3;

select c.email, p.id, p.name, p.price, w.description 
from wishlist as w
join products as p on p.id = w.id_reference
join customer as c on c.id = w.id_customer;

create table wallet (
	id	serial	not null,
	id_customer int not null,
	balance 	int not null default 0,
	primary key (id),
	constraint wallet_customer_unique unique (id_customer),
	constraint fk_wallet_customer foreign key (id_customer) references customer (id)
);


select * from customer;

insert into wallet (id_customer, balance)
	values	(1, '10000000'),
			(2, '5000000'),
			(3, '3000000'),
			(4, '500000');

select * from customer join wallet on customer.id = wallet.id_customer;

create table categories (
	id		varchar(10)	not null,
	name	varchar(100) not null,
	primary key(id)
);

select * from wishlist;
select * from customer;
select * from products;
select * from seller;
select * from wallet;
select * from categories;

alter table products
	drop column category;

alter table products
	add column id_category varchar(10);
	
alter table products
	add constraint fk_categories_products foreign key (id_category) references categories (id);

create type categories_enum as enum('makanan', 'minuman');

alter table products
 	add column category categories_enum;

insert into categories
	values ('c0001', 'makanan'),
			('c0002', 'minuman');

update products as p
set category = 'makanan'
where p.id >= 'p0001' and p.id <= 'p0004';

update products as p
set category = 'minuman'
where p.id >= 'p0005' and p.id <= 'p0009';

update products
set id_category = 'c0001'
where category = 'makanan';

update products
set id_category = 'c0002'
where category = 'minuman';

alter table products
	drop column category;

select * from products join categories on products.id_category = categories.id;

create table orders (
	id			serial	not null,
	total		int		not null,
	order_date	timestamp not null default current_timestamp,
	primary key (id)
);

create table order_detail (
	id_product	varchar(10)	not null,
	id_order	int			not null,
	price		int			not null,
	quantity	int			not null,
	primary key (id_product, id_order)
);

alter table order_detail 
	add constraint fk_order_detail_product foreign key (id_product) references products (id);

alter table order_detail 
	add constraint fk_order_detail_order foreign key (id_order) references orders (id);

select * from order_detail;
select * from orders;
select * from products;

insert into orders (total)
	values (1),
			(1),
			(1);

select * from products order by id;

delete from order_detail
where id_product = 'p0004';

insert into order_detail (id_product, id_order, price, quantity)
values ('p0001',1 ,1000 ,2 ),
		('p0002',1 ,1000 ,2 ),
		('p0003',1 ,1000 ,2 ),
		('p0004',1 ,1000,2 );

insert into order_detail (id_product, id_order, price, quantity)
values ('p0004',2 ,1000 ,2 ),
		('p0005',2 ,1000 ,2 ),
		('p0006',2 ,1000 ,2 );

insert into order_detail (id_product, id_order, price, quantity)
values ('p0002',3 ,1000 ,2 ),
		('p0003',3 ,1000 ,2 ),
		('p0004',3 ,1000 ,2 );

select * 
from orders as o
join order_detail as od on od.id_order = o.id
join products as p on od.id_product = p.id;

select * from categories;

insert into categories (id, name)
	values ('c0003', 'laptop'),
			('c0004', 'gadget'),
			('c0005', 'pulsa');



