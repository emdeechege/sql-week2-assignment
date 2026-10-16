-- CREATE schema assignment
CREATE SCHEMA assignment;
-- CREATE Customers table in the assignment schema
CREATE TABLE assignment.customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    phone_number VARCHAR(50),
    registration_date DATE,
    membership_status VARCHAR(10)
);
-- CREATE Products table in the assignment schema
CREATE TABLE assignment.products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10, 2),
    supplier VARCHAR(100),
    stock_quantity INT
);
-- CREATE Sales table in the assignment schema
CREATE TABLE assignment.sales (
    sale_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity_sold INT,
    sale_date DATE,
    total_amount DECIMAL(10, 2),
    FOREIGN KEY (customer_id) REFERENCES assignment.customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES assignment.products(product_id)
);
-- CREATE Inventory table in the assignment schema
CREATE TABLE assignment.inventory (
    product_id INT PRIMARY KEY,
    stock_quantity INT,
    FOREIGN KEY (product_id) REFERENCES assignment.products(product_id)
);
-- Inserting data into assignment.Customers table
INSERT INTO assignment.Customers (
        customer_id,
        first_name,
        last_name,
        email,
        phone_number,
        registration_date,
        membership_status
    )
VALUES (
        1,
        'Karen',
        'Molina',
        'gonzalezkimberly@glass.com',
        '(728)697-1206',
        '2020-08-27',
        'Bronze'
    ),
    (
        2,
        'Elizabeth',
        'Archer',
        'tramirez@gmail.com',
        '778.104.6553',
        '2023-08-28',
        'Silver'
    ),
    (
        3,
        'Roberta',
        'Massey',
        'davislori@gmail.com',
        '+1-365-606-7458x399',
        '2024-06-12',
        'Bronze'
    ),
    (
        4,
        'Jacob',
        'Adams',
        'andrew72@hotmail.com',
        '246-459-1425x462',
        '2023-02-10',
        'Gold'
    ),
    (
        5,
        'Cynthia',
        'Lowery',
        'suarezkiara@ramsey.com',
        '001-279-688-8177x4015',
        '2020-11-13',
        'Silver'
    ),
    (
        6,
        'Emily',
        'King',
        'igoodwin@howard.com',
        '(931)575-5422x5900',
        '2021-05-01',
        'Silver'
    ),
    (
        7,
        'Linda',
        'Larsen',
        'pware@yahoo.com',
        '289-050-2028x7673',
        '2021-08-20',
        'Silver'
    ),
    (
        8,
        'Angela',
        'Hanson',
        'zanderson@gmail.com',
        '+1-403-917-3585',
        '2023-03-17',
        'Bronze'
    ),
    (
        9,
        'Whitney',
        'Wilson',
        'norma70@yahoo.com',
        '001-594-317-6656',
        '2024-01-27',
        'Bronze'
    ),
    (
        10,
        'Angela',
        'Atkins',
        'burnsjorge@medina.org',
        '344.217.5788',
        '2025-02-05',
        'Silver'
    ),
    (
        11,
        'Gary',
        'Lucero',
        'ssnyder@hotmail.com',
        '001-842-595-7853',
        '2024-10-08',
        'Silver'
    ),
    (
        12,
        'Matthew',
        'Romero',
        'jennifer22@gmail.com',
        '556.328.91896',
        '2022-04-07',
        'Bronze'
    ),
    (
        13,
        'Ronald',
        'Thompson',
        'hramos@hayes.biz',
        '298-487-2483',
        '2023-07-31',
        'Bronze'
    ),
    (
        14,
        'Suzanne',
        'Anderson',
        'michaelcole@ruiz-ware.com',
        '+1-018-029-7257',
        '2023-11-02',
        'Bronze'
    ),
    (
        15,
        'Mary',
        'Kelly',
        'matthewmurphy@gmail.com',
        '(845)934-9x286',
        '2021-01-20',
        'Bronze'
    ),
    (
        16,
        'John',
        'George',
        'burnettlauren@gmail.com',
        '+1-708-200-4286',
        '2022-05-17',
        'Bronze'
    ),
    (
        17,
        'James',
        'Rodriguez',
        'brownbrian@blair-sanford.com',
        '8826047658',
        '2022-11-25',
        'Gold'
    ),
    (
        18,
        'Steven',
        'Burnett',
        'zblackburn@yahoo.com',
        '(055)912-6726x1246',
        '2020-01-28',
        'Gold'
    ),
    (
        19,
        'Jonathan',
        'White',
        'millsseth@choi-kelly.org',
        '755-979-1934x772',
        '2022-02-06',
        'Bronze'
    ),
    (
        20,
        'Christopher',
        'Santiago',
        'heidimaddox@hotmail.com',
        '118-589-6973x058',
        '2021-10-16',
        'Silver'
    ),
    (
        21,
        'John',
        'Diaz',
        'gsmith@hotmail.com',
        '369.915.4337',
        '2022-09-17',
        'Gold'
    ),
    (
        22,
        'Curtis',
        'Rose',
        'ryanmartinez@moore.com',
        '(921)461-2128',
        '2021-12-14',
        'Bronze'
    ),
    (
        23,
        'Charles',
        'Hughes',
        'jonesangela@frank-lynn.com',
        '(152)603-5387x8994',
        '2024-07-29',
        'Silver'
    ),
    (
        24,
        'Sarah',
        'Cooke',
        'whitedennis@tucker.org',
        '(641)830-6756x56741',
        '2024-12-15',
        'Bronze'
    ),
    (
        25,
        'Luis',
        'Harrison',
        'melvin70@gmail.com',
        '516.509.9493',
        '2021-08-19',
        'Silver'
    ),
    (
        26,
        'Annette',
        'Greene',
        'aaron68@hall.com',
        '(733)734-1847x1078',
        '2025-04-12',
        'Bronze'
    ),
    (
        27,
        'Melissa',
        'Jacobson',
        'becklarry@gmail.com',
        '562-245-7784x4729',
        '2023-04-28',
        'Bronze'
    ),
    (
        28,
        'Julie',
        'Gardner',
        'adamsrodney@hall.com',
        '+1-014-029-3206x188',
        '2024-03-31',
        'Gold'
    ),
    (
        29,
        'Margaret',
        'Taylor',
        'lfuller@hotmail.com',
        '(299)340-8900x297',
        '2021-09-06',
        'Bronze'
    ),
    (
        30,
        'Erika',
        'Mckee',
        'wsmith@gmail.com',
        '(160)040-7321',
        '2021-05-25',
        'Silver'
    ),
    (
        31,
        'Donna',
        'Whitney',
        'justinnicholson@gmail.com',
        '7086491657',
        '2022-08-07',
        'Gold'
    ),
    (
        32,
        'Kristina',
        'Wade',
        'ashley30@richards-young.com',
        '603-604-2831x303',
        '2024-03-16',
        'Silver'
    ),
    (
        33,
        'Joshua',
        'Green',
        'ihartman@yahoo.com',
        '988-232-8285x00933',
        '2024-05-14',
        'Silver'
    ),
    (
        34,
        'John',
        'Leblanc',
        'herickson@green.info',
        '229.016.2527x20209',
        '2022-12-24',
        'Silver'
    ),
    (
        35,
        'Nicholas',
        'Campbell',
        'ghernandez@hotmail.com',
        '(982)215-6626',
        '2022-06-06',
        'Gold'
    ),
    (
        36,
        'Christopher',
        'Hicks',
        'ryan48@gmail.com',
        '884.881.7758',
        '2021-04-03',
        'Silver'
    ),
    (
        37,
        'Craig',
        'Miller',
        'scampbell@johnson.net',
        '390-328-7286x021',
        '2024-04-30',
        'Silver'
    ),
    (
        38,
        'Jennifer',
        'Bailey',
        'dwright@hotmail.com',
        '001-992-011-9250',
        '2022-09-07',
        'Silver'
    ),
    (
        39,
        'Emma',
        'Davis',
        'lisalester@hotmail.com',
        '911.706.3025',
        '2021-06-04',
        'Gold'
    ),
    (
        40,
        'Michael',
        'Wilson',
        'lmerritt@wallace-wang.com',
        '462.021.3233',
        '2025-01-14',
        'Bronze'
    ),
    (
        41,
        'Sarah',
        'Church',
        'deniseramos@gmail.com',
        '(840)285-3653x61868',
        '2021-03-14',
        'Silver'
    ),
    (
        42,
        'Carolyn',
        'Stevenson',
        'george62@garrison.net',
        '040.179.1155',
        '2024-07-26',
        'Silver'
    ),
    (
        43,
        'Sarah',
        'Cole',
        'amandamartin@hotmail.com',
        '481-651-5206x4800',
        '2024-07-27',
        'Silver'
    ),
    (
        44,
        'Jeremiah',
        'Lozano',
        'bethany38@lopez.net',
        '846-327-7426',
        '2023-01-02',
        'Bronze'
    ),
    (
        45,
        'Leslie',
        'Boyd',
        'cartermorgan@scott-franco.com',
        '+1-583-786-3525',
        '2022-10-22',
        'Silver'
    ),
    (
        46,
        'Carrie',
        'Anderson',
        'stevenlivingston@yahoo.com',
        '+1-086-709-5530x6149',
        '2024-08-23',
        'Gold'
    ),
    (
        47,
        'Jared',
        'Davis',
        'mooretodd@cook.com',
        '001-069-544-8807x2397',
        '2022-08-29',
        'Bronze'
    ),
    (
        48,
        'James',
        'Soto',
        'patriciaburns@yahoo.com',
        '129.857.8193x421',
        '2023-01-27',
        'Gold'
    ),
    (
        49,
        'Cody',
        'Kline',
        'bradfordleslie@hotmail.com',
        '+1-710-706-3703x7998',
        '2022-06-28',
        'Bronze'
    ),
    (
        50,
        'Jennifer',
        'Perkins',
        'austinowens@hill.info',
        '762.009.1882',
        '2020-10-19',
        'Silver'
    );
select *
from assignment.customers;
-- Inserting data into assignment.Products table
INSERT INTO assignment.Products (
        product_id,
        product_name,
        category,
        price,
        supplier,
        stock_quantity
    )
VALUES (1, 'Laptop', 'Electronics', 999.99, 'Dell', 50),
    (
        2,
        'Smartphone',
        'Electronics',
        799.99,
        'Samsung',
        150
    ),
    (
        3,
        'Washing Machine',
        'Appliances',
        499.99,
        'LG',
        30
    ),
    (
        4,
        'Headphones',
        'Accessories',
        199.99,
        'Sony',
        100
    ),
    (
        5,
        'Refrigerator',
        'Appliances',
        1200.00,
        'Whirlpool',
        40
    ),
    (
        6,
        'Smart TV',
        'Electronics',
        1500.00,
        'Samsung',
        20
    ),
    (
        7,
        'Microwave',
        'Appliances',
        180.00,
        'Panasonic',
        75
    ),
    (8, 'Blender', 'Appliances', 50.00, 'Ninja', 200),
    (
        9,
        'Gaming Console',
        'Electronics',
        350.00,
        'Sony',
        60
    ),
    (
        10,
        'Wireless Mouse',
        'Accessories',
        25.00,
        'Logitech',
        300
    ),
    (
        11,
        'Keyboard',
        'Accessories',
        49.99,
        'Logitech',
        250
    ),
    (
        12,
        'Monitor',
        'Electronics',
        250.00,
        'Acer',
        120
    ),
    (
        13,
        'External Hard Drive',
        'Electronics',
        80.00,
        'Seagate',
        90
    ),
    (14, 'Tablet', 'Electronics', 400.00, 'Apple', 70),
    (
        15,
        'Smartwatch',
        'Electronics',
        199.99,
        'Apple',
        120
    );
select *
from assignment.products;
-- Inserting data into assignment.Sales table
INSERT INTO assignment.Sales (
        sale_id,
        customer_id,
        product_id,
        quantity_sold,
        sale_date,
        total_amount
    )
VALUES (1, 1, 1, 1, '2023-07-15', 999.99),
    (2, 2, 2, 2, '2023-08-20', 1599.98),
    (3, 3, 3, 1, '2023-09-10', 499.99),
    (4, 4, 4, 3, '2023-07-25', 599.97),
    (5, 5, 5, 1, '2023-06-18', 1200.00),
    (6, 6, 6, 1, '2023-10-05', 1500.00),
    (7, 7, 7, 1, '2023-08-01', 180.00),
    (8, 8, 8, 2, '2023-09-02', 100.00),
    (9, 9, 9, 1, '2023-10-10', 350.00),
    (10, 10, 10, 3, '2023-11-12', 75.00),
    (11, 11, 11, 2, '2023-12-01', 100.00),
    (12, 12, 12, 1, '2023-12-07', 250.00),
    (13, 13, 13, 1, '2024-01-15', 80.00),
    (14, 14, 14, 1, '2024-02-05', 400.00),
    (15, 15, 15, 1, '2024-01-05', 199.99);
-- Inserting data into assignment.Inventory table
INSERT INTO assignment.inventory (product_id, stock_quantity)
VALUES (1, 50),
    (2, 150),
    (3, 30),
    (4, 100),
    (5, 40),
    (6, 20),
    (7, 75),
    (8, 200),
    (9, 60),
    (10, 300),
    (11, 250),
    (12, 120),
    (13, 90),
    (14, 70),
    (15, 120);
-- Select all data from assignment.Customers table
SELECT *
FROM assignment.Customers;
-- Select all data from assignment.Products table
SELECT *
FROM assignment.Products;
-- Select all data from assignment.Sales table
SELECT *
FROM assignment.Sales;
-- Select all data from assignment.Inventory table
SELECT *
FROM assignment.Inventory;
-- 1. Write a query to select all data from the `Customers` table.
select *
from customers c;
-- 2. Write a query to select the total number of products from the `Products` table.
select count(*)
from products p;
-- 3. Write a query to select the product name and its price from the `Products` table where the price is greater than 500.
select product_name,
    price
from products p
where p.price > 500;
-- 4. Write a query to find the average price of all products from the `Products` table.
select avg(price) as avg_product_price
from products p;
-- 5. Write a query to find the total sales amount across all records from the `Sales` table.
select sum(total_amount) as total_sales_amount
from sales s;
-- 6. Write a query to select distinct membership statuses from the `Customers` table.
select distinct c.membership_status
from customers c;
-- 7. Write a query to concatenate first and last names of all customers and show the result as `full_name`.
select concat(first_name, ' ', last_name) as full_name
from customers;
-- 8. Write a query to find all products in the `Products` table where the category is 'Electronics'.
select *
from products p
where category = 'Electronics';
-- 9. Write a query to find the highest price from the `Products` table.
select max(price) as highest_price
from products p;
-- 10. Write a query to count the number of sales for each product from the `Sales` table.
select s.product_id,
    p.product_name,
    count(s.product_id)
from sales s
    inner join products p on s.product_id = p.product_id
group by s.product_id,
    p.product_name;
-- 11. Write a query to find the total quantity sold for each product from the `Sales` table.
select s.product_id,
    p.product_name,
    s.quantity_sold,
    count(s.product_id)
from sales s
    inner join products p on s.product_id = p.product_id
group by (s.product_id, s.quantity_sold, p.product_name)
order by s.quantity_sold desc;
-- 12. Write a query to find the lowest price of products in the `Products` table.
select min(price) as lowest_price
from products p;
-- 13. Write a query to find customers who have purchased products with a price greater than 1000.
select concat(c.first_name, ' ', c.last_name),
    p.product_name,
    p.price
from sales s
    inner join customers c on s.customer_id = c.customer_id
    inner join products p on s.product_id = p.product_id
where p.price > 1000;
-- 14. Write a query to join the `Sales` and `Products` tables on product_id, and Show product name and total sales amount per product
select p.product_name,
    s.total_amount
from sales s
    inner join products p on s.product_id = p.product_id;
-- 15. Write a query to join the `Customers` and `Sales` tables and find the total amount spent by each customer.
select c.first_name,
    c.last_name,
    s.total_amount
from sales s
    inner join customers c on c.customer_id = s.customer_id;
-- 16. Write a query to join the `Customers`, `Sales`, and `Products` tables, and show each customer's first and last name, product name, and quantity sold.
select c.first_name,
    c.last_name,
    p.product_name,
    s.quantity_sold
from sales s
    inner join customers c on c.customer_id = s.customer_id
    inner join products p on s.product_id = p.product_id;
-- 17. Write a query to perform a self-join on the `Customers` table and find all pairs of customers who have the same membership status.
select distinct c1.customer_id,
    c1.first_name,
    c1.last_name,
    c2.customer_id,
    c2.first_name,
    c2.last_name,
    c1.membership_status
from customers c1
    join customers c2 on c1.membership_status = c2.membership_status
    and c1.customer_id < c2.customer_id
order by c1.membership_status,
    c1.customer_id;
-- 18. Write a query to join the `Sales` and `Products` tables, and calculate the total number of sales for each product.
select p.product_name,
    sum(p.price * s.quantity_sold) as total_sales_amount
from sales s
    inner join products p on s.product_id = p.product_id
group by p.product_name
order by total_sales_amount desc;
-- 19. Write a query to find the products in the `Products` table where the stock quantity is less than 10.
select p.product_name,
    i.stock_quantity
from inventory i
    inner join products p on i.product_id = p.product_id
where i.stock_quantity < 10;
-- 20. Write a query to join the `Sales` table and the `Products` table, and find products with total sales quantity greater than 5.
select p.product_name,
    s.quantity_sold
from sales s
    inner join products p on s.product_id = p.product_id
where s.quantity_sold > 5;
-- 21. Write a query to select customers who have purchased products that are either in the 'Electronics' or 'Appliances' category.
select c.first_name,
    c.last_name,
    p.product_name,
    p.category
from sales s
    inner join customers c on c.customer_id = s.customer_id
    inner join products p on s.product_id = p.product_id
where p.category in ('Electronics', 'Appliances');
-- 22. Write a query to calculate the total sales amount per product and group the result by product name.
select p.product_name,
    sum(p.price * s.quantity_sold) as total_sales_amount
from sales s
    inner join products p on s.product_id = p.product_id
group by p.product_name;
-- 23. Write a query to join the `Sales` table with the `Customers` table and select customers who made a purchase in the year 2023.
select c.first_name,
    c.last_name,
    s.total_amount,
    s.sale_date
from sales s
    inner join customers c on c.customer_id = s.customer_id
where extract(
        year
        from s.sale_date
    ) = 2024;
-- 24. Write a query to find the customers with the highest total sales in 2023.
select c.customer_id,
    c.first_name,
    c.last_name,
    sum(s.total_amount) as total_sales_2023
from sales s
    inner join customers c on c.customer_id = s.customer_id
where extract(
        year
        from s.sale_date
    ) = 2023
group by c.customer_id,
    c.first_name,
    c.last_name
order by total_sales_2023 desc;
-- 25. Write a query to join the `Products` and `Sales` tables and select the most expensive product sold.
select p.product_name,
    max(p.price) as most_expensive
from sales s
    inner join products p on s.product_id = p.product_id
group by p.product_name
order by most_expensive desc
limit 1;
-- Sec approach
select p.product_name,
    p.price
from products p
    inner join sales s on p.product_id = s.product_id
where p.price = (
        select max(price)
        from products
    )
order by s.sale_date;
-- 26. Write a query to find the total number of customers who have purchased products worth more than 500.
select c.customer_id,
    c.first_name,
    c.last_name,
    sum(s.total_amount) as sales_amount_over_500
from sales s
    inner join customers c on c.customer_id = s.customer_id
where s.total_amount > 500
group by c.customer_id,
    c.first_name,
    c.last_name;
-- 27. Write a query to join the `Products`, `Sales`, and `Customers` tables and find the total number of sales made by customers who are in the 'Gold' membership tier.
select c.first_name,
    c.last_name,
    c.membership_status,
    p.product_name,
    p.category,
    sum(s.total_amount) as total_sales
from sales s
    inner join customers c on c.customer_id = s.customer_id
    inner join products p on s.product_id = p.product_id
where c.membership_status = 'Gold'
group by c.first_name,
    c.last_name,
    c.membership_status,
    p.product_name,
    p.category;
-- 28. Write a query to join the `Products` and `Inventory` tables and find all products that have low stock (less than 10).
select p.product_name,
    i.stock_quantity
from inventory i
    inner join products p on i.product_id = p.product_id
where i.stock_quantity < 10;
-- 29. Write a query to find customers who have purchased more than 5 products and show the total quantity of products they have bought.
select c.customer_id,
    c.first_name,
    c.last_name,
    count(distinct s.product_id) as products_purchased,
    sum(s.quantity_sold) as total_quantity
from customers c
    inner join sales s on c.customer_id = s.customer_id
group by c.customer_id,
    c.first_name,
    c.last_name
having count(distinct s.product_id) > 5
order by total_quantity desc;
-- 30. Write a query to find the average quantity sold per product.
select round(avg(s.quantity_sold), 2) as average_qty_sold
from sales s;
-- 31. Write a query to find the number of sales made in the month of December 2023.
select sum(s.total_amount) as dec_2023_sales
from sales s
where extract(
        year
        from s.sale_date
    ) = 2023
    and extract(
        month
        from s.sale_date
    ) = '12';
-- 32. Write a query to find the total amount spent by each customer in 2023 and list the customers in descending order.
select concat(c.first_name, ' ', c.last_name) as full_name,
    sum(s.total_amount) as total_amount_spent
from sales s
    left join customers c on -- all customers are considered
    s.customer_id = c.customer_id
where extract(
        year
        from s.sale_date
    ) = 2023
group by full_name
order by total_amount_spent desc;
-- 33. Write a query to find all products that have been sold but have less than 5 units left in stock.
select s.product_id,
    i.stock_quantity
from sales s
    inner join inventory i -- only products that have been sold appear
    on i.product_id = s.product_id
where i.stock_quantity < 5;
-- 34. Write a query to find the total sales for each product and order the result by the highest sales.
select p.product_id,
    p.product_name,
    sum(s.total_amount) as total_sales
from sales s
    inner join products p -- considers only those sold
    on s.product_id = p.product_id
group by p.product_id,
    p.product_name
order by total_sales desc;
-- 35. Write a query to find all customers who bought products within 7 days of their registration date.
select concat(c.first_name, ' ', c.last_name) as full_name,
    sum(s.total_amount) as total_amount_spent
from sales s
    inner join customers c on -- all customers who bought
    s.customer_id = c.customer_id
where s.sale_date between c.registration_date AND c.registration_date + INTERVAL '7 days'
group by full_name
order by total_amount_spent desc;
-- 36. Write a query to join the `Sales` table with the `Products` table and filter the results by products priced between 100 and 500.
select p.product_name,
    p.price
from sales s
    inner join products p on s.product_id = p.product_id
where p.price between 100 and 500
order by p.price desc;
-- 37. Write a query to find the most frequent customer who made purchases from the `Sales` table.
select customer_id,
    COUNT(*) as purchase_count
from sales
group by customer_id
order by customer_id,
    purchase_count desc
limit 1;
-- all customers bought once. Will work if another order is placed
-- 38. Write a query to find the total quantity of products sold per customer.
select customer_id,
    sum(quantity_sold) as purchased_quantity
from sales
group by customer_id
order by purchased_quantity desc;
-- 39. Write a query to find the products with the highest stock and lowest stock, and display them together in a single result set.
SELECT MAX(stock_quantity) AS max_stock,
    MIN(stock_quantity) AS min_stock
FROM inventory;
select MAX(stock_quantity) as max_stock,
    MIN(stock_quantity) as min_stock,
    MAX(
        case
            when stock_quantity = (
                select MAX(stock_quantity)
                from inventory
            ) then product_id
        end
    ) as max_stock_id,
    MIN(
        case
            when stock_quantity = (
                select MIN(stock_quantity)
                from inventory
            ) then product_id
        end
    ) as min_stock_id
from inventory;
-- not my solution
-- 40. Write a query to find products whose names contain the word 'Phone' and their total sales.
select p.product_name,
    s.total_amount as total_sales
from sales s
    inner join products p on p.product_id = s.product_id
where p.product_name like '%phone%';
-- 41. Write a query to perform an `INNER JOIN` between `Customers` and `Sales`, then display the total sales amount and the product names for customers in the 'Gold' membership status.
select c.first_name,
    c.last_name,
    c.membership_status,
    p.product_name,
    p.category,
    sum(s.total_amount) as total_sales
from sales s
    inner join customers c on c.customer_id = s.customer_id
    inner join products p on s.product_id = p.product_id
where c.membership_status = 'Gold'
group by c.first_name,
    c.last_name,
    c.membership_status,
    p.product_name,
    p.category;
-- 42. Write a query to find the total sales of products by category.
select p.category,
    sum(s.total_amount) as total_sales_per_category
from sales s
    inner join products p on s.product_id = p.product_id
group by p.category
order by total_sales_per_category desc;
-- 43. Write a query to join the `Products` table with the `Sales` table, and calculate the total sales for each product, grouped by month and year.
select p.product_name,
    extract(
        year
        from s.sale_date
    ) as year_,
    extract(
        month
        from s.sale_date
    ) as month_,
    sum(s.total_amount) as total_sales
from sales s
    inner join products p on s.product_id = p.product_id
group by p.product_name,
    year_,
    month_
order by year_ desc,
    month_ desc,
    total_sales desc;
-- 44. Write a query to join the `Sales` and `Inventory` tables and find products that have been sold but still have stock remaining.
select s.product_id,
    i.stock_quantity
from sales s
    inner join inventory i -- only products sold
    on i.product_id = s.product_id
where i.stock_quantity > 0
order by i.stock_quantity desc;
-- 45. Write a query to find the top 5 customers who have made the highest purchases.
select concat(c.first_name, ' ', c.last_name) as customer_name,
    sum(s.total_amount) as total_purchases
from sales s
    inner join customers c on c.customer_id = s.customer_id
group by customer_name
order by total_purchases desc
limit 5;
-- 46. Write a query to calculate the total number of unique products sold in 2023.
select count(distinct product_id) as total_unique_products_sold
from sales
where extract(
        year
        from sale_date
    ) = 2023;
-- 47. Write a query to find the products that have not been sold in the last 6 months.
select p.product_name
from products p
    left join sales s -- preserves all products from the left table (products)
    on p.product_id = s.product_id
    and s.sale_date >= CURRENT_DATE - interval '6 months'
where s.product_id is null;
-- 48. Write a query to select the products with a price range between $200 and $800, and find the total quantity sold for each.
select p.product_name,
    p.price,
    sum(s.quantity_sold) as total_qty_sold
from sales s
    inner join products p on p.product_id = s.product_id
where p.price between 200 and 800
group by p.price,
    p.product_name
order by total_qty_sold desc;
-- 49. Write a query to find the customers who spent the most money in the year 2023.
select concat(c.first_name, ' ', c.last_name) as full_name,
    sum(s.total_amount) as total_amount_spent
from sales s
    left join customers c on -- all customers are considered
    s.customer_id = c.customer_id
where extract(
        year
        from s.sale_date
    ) = 2023
group by full_name
order by total_amount_spent desc;
-- 50. Write a query to select the products that have been sold more than 100 times and have a price greater than 200.
select p.product_name,
    p.price,
    COUNT(*) AS times_sold
from sales s
    inner join products p ON p.product_id = s.product_id
where p.price > 200
group by p.product_id,
    p.product_name,
    p.price
HAVING COUNT(*) > 100
order by times_sold DESC;
-- SUBQUERY QUESTIONS
-- 51. Which customers have spent more than the average spending of all customers?
select c.first_name,
    c.last_name,
    SUM(s.total_amount) AS total_spent
from customers c
    inner JOIN sales s ON c.customer_id = s.customer_id
group by c.first_name,
    c.last_name
HAVING SUM(s.total_amount) > (
        select avg(s2.total_amount) AS avg_spend
        from sales s2
    );
-- 52. Which products are priced higher than the average price of all products?
select p.product_name,
    p.price
from products p
where p.price > (
        select avg(p2.price) as avg_price
        from products p2
    )
order by p.price desc;
-- 53. Which customers have never made a purchase?
select c.first_name,
    c.last_name
from customers c
    LEFT JOIN sales s ON c.customer_id = s.customer_id -- preserve everything in customer column
where s.customer_id IS NULL;
-- filter out those with no sales records
-- 54. Which products have never been sold?
select p.product_name
from products p
    left join sales s -- preserve all products
    on p.product_id = s.product_id
where s.product_id is null;
-- filter out products with no sales records
-- 55. Which customer made the single most expensive purchase (total amount)?
select c.first_name,
    c.last_name,
    s.total_amount
from customers c
    inner join sales s on c.customer_id = s.customer_id
order by s.total_amount desc
limit 1;
--sub querry
select c.first_name,
    c.last_name,
    s.total_amount
from customers c
    inner join sales s on c.customer_id = s.customer_id
where s.total_amount = (
        select MAX(total_amount)
        from sales
    );
-- 56. Which products have total sales greater than the average total sales across all products?
select p.product_name,
    SUM(s.total_amount) AS total_sale
from products p
    inner JOIN sales s on p.product_id = s.product_id
group by p.product_name
having SUM(s.total_amount) > (
        select AVG(product_total)
        from (
                select SUM(total_amount) AS product_total
                from sales
                group by product_id
            ) AS product_totals
    );
-- 57. Which customers registered earlier than the average registration date?
-- Average of a date column can be calculated using; SELECT TO_TIMESTAMP(AVG(EXTRACT(EPOCH FROM registration_date)))::DATE FROM assignment.customers
-- CONVERTS DATES TO EPOCH SECONDS, AVERAGES THEM, CONVERTS BACK TO TIMESTAMP
select c.first_name,
    c.last_name,
    c.registration_date
from customers c
where c.registration_date < (
        SELECT TO_TIMESTAMP(
                AVG(
                    EXTRACT(
                        EPOCH
                        FROM c.registration_date
                    )
                )
            )
        FROM customers c
    )
order by c.registration_date desc;
-- 58. Which products have a price higher than the average price within their own category?
-- correlated subquery
select p.product_name,
    p.category,
    p.price
from products p
where p.price > (
        select AVG(p2.price)
        from products p2
        where p2.category = p.category
    );
-- 59. Which customers have spent more than the customer with ID = 10?
select c.first_name,
    c.last_name,
    SUM(s.total_amount) as total_spent
from customers c
    inner join sales s on c.customer_id = s.customer_id
group by c.customer_id,
    c.first_name,
    c.last_name
having SUM(s.total_amount) > (
        select SUM(s2.total_amount)
        from sales s2
        where s2.customer_id = 10
    );
-- 60. Which products have total quantity sold greater than the overall average quantity sold?
select p.product_id,
    p.product_name
from sales s
    inner join products p on p.product_id = s.product_id
group by p.product_id,
    p.product_name
having sum(s.quantity_sold) > (
        select avg(total_qty)
        from (
                select sum(quantity_sold) as total_qty
                from sales
                group by product_id
            ) as product_totals
    );
-- COMMON TABLE EXPRESSIONS (CTEs)
-- 61. Create an intermediate result that calculates the total amount spent by each customer,
--     then determine which customers are the top 5 highest spenders.
with customer_spending as (
    select c.customer_id,
        concat(c.first_name, ' ', c.last_name) as customer_name,
        sum(s.total_amount) as total_spent
    from customers c
        inner join sales s on c.customer_id = s.customer_id
    group by c.customer_id,
        c.first_name,
        c.last_name
)
select customer_name,
    total_spent
from customer_spending
order by total_spent desc
limit 5;
-- 62. Create an intermediate result that calculates total quantity sold per product,
--     then determine which products are the top 3 most sold.
with total_qty_sold as(
    select p.product_id,
        p.product_name,
        sum(s.quantity_sold) as sold_qty
    from sales s
        inner join products p on p.product_id = s.product_id
    group by p.product_id,
        p.product_name
)
select product_name,
    sold_qty
from total_qty_sold
order by sold_qty desc
limit 3;
-- 63. Create an intermediate result showing total sales per product category,
--     then determine which category generates the highest revenue.
with category_sales AS (
    select p.category,
        SUM(s.total_amount) AS total_revenue
    from products p
        inner join sales s on p.product_id = s.product_id
    group by p.category
)
select category,
    total_revenue
from category_sales
order by total_revenue desc
LIMIT 1;
-- 64. Create an intermediate result that calculates the number of purchases per customer,
--     then identify customers who purchased more than twice.
with customer_purchases AS (
    select c.customer_id,
        concat(c.first_name, ' ', c.last_name) as customer_name,
        count(*) as purchase_count
    from customers c
        inner join sales s on c.customer_id = s.customer_id
    group by c.customer_id,
        c.first_name,
        c.last_name
)
select customer_name
from customer_purchases
where purchase_count > 2;
-- 65. Create an intermediate result that calculates the total quantity sold per product,
--     then determine which products sold more than the average quantity sold.
with product_totals as (
    select p.product_id,
        p.product_name,
        sum(s.quantity_sold) as total_quantity_sold
    from products p
        inner join sales s on p.product_id = s.product_id
    group by p.product_id,
        p.product_name
)
select pt.product_name,
    pt.total_quantity_sold
from product_totals pt
where pt.total_quantity_sold > (
        select avg(total_quantity_sold)
        from product_totals
    );
-- 66. Create an intermediate result that calculates total spending per customer,
--     then determine which customers spent more than the average spending.
with customer_spending as (
    select c.customer_id,
        concat(c.first_name, ' ', c.last_name) as customer_name,
        sum(s.total_amount) as total_spent
    from customers c
        inner join sales s on c.customer_id = s.customer_id
    group by c.customer_id,
        c.first_name,
        c.last_name
)
select cs.customer_name,
    cs.total_spent
from customer_spending cs
where cs.total_spent > (
        select avg(total_spent)
        from customer_spending
    )
order by cs.total_spent desc;
-- 67. Create an intermediate result that calculates total revenue per product,
--     then list the products ordered from highest revenue to lowest.
with product_revenue as (
    select p.product_id,
        p.product_name,
        sum(s.total_amount) as total_revenue
    from products p
        inner join sales s on p.product_id = s.product_id
    group by p.product_id,
        p.product_name
)
select product_name,
    total_revenue
from product_revenue
order by total_revenue desc;
-- 68. Create an intermediate result showing monthly sales totals,
--     then determine which month had the highest revenue.
with monthly_sales as (
    select extract(
            year
            from sale_date
        ) as year,
        extract(
            month
            from sale_date
        ) as month,
        sum(total_amount) as revenue
    from sales
    group by year,
        month
)
select year,
    month,
    revenue
from monthly_sales
order by revenue desc
limit 1;
-- 69. Create an intermediate result that calculates the number of sales per product,
--     then determine which products were purchased by more than three customers.
with product_customers as (
    select p.product_id,
        p.product_name,
        count(distinct s.customer_id) as customer_count
    from products p
        inner join sales s on p.product_id = s.product_id
    group by p.product_id,
        p.product_name
)
select product_name,
    customer_count
from product_customers
where customer_count > 3;
-- 70. Create an intermediate result showing total quantity sold per product,
--     then identify products that sold less than the average quantity sold.
with product_totals as (
    select p.product_id,
        p.product_name,
        sum(s.quantity_sold) as total_quantity_sold
    from products p
        inner join sales s on p.product_id = s.product_id
    group by p.product_id,
        p.product_name
)
select product_name,
    total_quantity_sold
from product_totals
where total_quantity_sold < (
        select avg(total_quantity_sold)
        from product_totals
    );
-- WINDOW FUNCTION QUESTIONS
-- 71. Rank customers based on the total amount they have spent.
select c.customer_id,
    concat(c.first_name, ' ', c.last_name) as customer_name,
    sum(s.total_amount) as total_spent,
    rank() over (
        order by sum(s.total_amount) desc
    ) as customer_rank
from customers c
    inner join sales s on c.customer_id = s.customer_id
group by c.customer_id,
    c.first_name,
    c.last_name;
-- 72. Rank products based on total quantity sold.
select p.product_id,
    p.product_name,
    sum(s.quantity_sold) as qty_sold,
    rank() over(
        order by sum(s.quantity_sold) desc
    ) as product_rank
from products p
    inner join sales s on p.product_id = s.product_id
group by p.product_id,
    p.product_name;
-- 73. Identify the 3rd highest spending customer.
with ranked_customers as (
    select c.customer_id,
        concat(c.first_name, ' ', c.last_name) as customer_name,
        sum(s.total_amount) as total_spent,
        rank() over (
            order by sum(s.total_amount) desc
        ) as rnk
    from customers c
        inner join sales s on c.customer_id = s.customer_id
    group by c.customer_id,
        c.first_name,
        c.last_name
)
select customer_name,
    total_spent,
    rnk
from ranked_customers
where rnk = 3;
-- 74. Identify the 2nd most expensive product.
with ranked_products as (
    select product_name,
        price,
        rank() over (
            order by price desc
        ) as price_rank
    from products
)
select product_name,
    price,
    price_rank
from ranked_products
where price_rank = 2;
-- 75. Show the ranking of products within each category based on price.
select product_name,
    category,
    price,
    rank() over (
        partition by category
        order by price desc
    ) as price_rank
from products;
-- 76. Show the ranking of customers based on the number of purchases they made.
select c.customer_id,
    concat(c.first_name, ' ', c.last_name) as customer_name,
    count(*) as purchase_count,
    rank() over (
        order by count(*) desc
    ) as purchase_rank
from customers c
    inner join sales s on c.customer_id = s.customer_id
group by c.customer_id,
    c.first_name,
    c.last_name;
-- 77. Show the running total of sales amounts ordered by sale_date.
select sale_date,
    total_amount,
    sum(total_amount) over (
        order by sale_date
    ) as running_total
from sales
order by sale_date;
-- 78. Show the previous sale amount for each sale ordered by sale_date. -- LAG
select sale_date,
    total_amount,
    lag(total_amount) over (
        order by sale_date
    ) as previous_amount
from sales
order by sale_date;
-- 79. Show the next sale amount for each sale ordered by sale_date. -- LEAD
select sale_date,
    total_amount,
    lead(total_amount) over (
        order by sale_date
    ) as next_amount
from sales
order by sale_date;
-- 80. Divide customers into 4 groups based on total spending.
with customer_spending as (
    select c.customer_id,
        concat(c.first_name, ' ', c.last_name) as customer_name,
        sum(s.total_amount) as total_spent
    from customers c
        inner join sales s on c.customer_id = s.customer_id
    group by c.customer_id,
        c.first_name,
        c.last_name
)
select customer_name,
    total_spent,
    ntile(4) over (
        order by total_spent desc
    ) as spending_group
from customer_spending
order by total_spent desc;
-- =====================================================
-- ADVANCED ANALYTICAL QUESTIONS
-- =====================================================
-- 81. Which customers bought products in more than one category?
select c.customer_id,
    concat(c.first_name, ' ', c.last_name) as customer_name
from customers c
    inner join sales s on c.customer_id = s.customer_id
    inner join products p on s.product_id = p.product_id
group by c.customer_id,
    c.first_name,
    c.last_name
having count(distinct p.category) > 1;
-- 82. Which customers purchased products within 7 days of registering?
select c.customer_id,
    concat(c.first_name, ' ', c.last_name) as customer_name
from customers c
    inner join sales s on c.customer_id = s.customer_id
where s.sale_date >= c.registration_date -- customer must register before first sale
    and s.sale_date <= c.registration_date + interval '7 days';
-- 83. Which products have lower stock remaining than the average stock quantity?
select product_id,
    stock_quantity
from inventory
where stock_quantity < (
        select avg(stock_quantity)
        from inventory
    );
-- 84. Which customers purchased the same product more than once?
select c.customer_id,
    concat(c.first_name, ' ', c.last_name) as customer_name,
    p.product_name
from customers c
    inner join sales s on c.customer_id = s.customer_id
    inner join products p on s.product_id = p.product_id
group by c.customer_id,
    c.first_name,
    c.last_name,
    p.product_name
having count(*) > 1;
-- 85. Which product categories generated the highest total revenue?
select p.product_id,
    p.product_name,
    sum(s.quantity_sold) as total_quantity_sold
from sales s
    join products p on s.product_id = p.product_id
group by p.product_id,
    p.product_name
order by total_quantity_sold desc
limit 3;
-- 87. Which customers purchased the most expensive product?
select distinct c.customer_id,
    c.first_name,
    c.last_name,
    p.product_name,
    p.price
from customers c
    join sales s on c.customer_id = s.customer_id
    join products p on s.product_id = p.product_id
where p.price = (
        select max(price)
        from products
    );
-- 88. Which products were purchased by the highest number of unique customers?
select p.product_id,
    p.product_name,
    count(distinct s.customer_id) as unique_customers
from sales s
    join products p on s.product_id = p.product_id
group by p.product_id,
    p.product_name
order by unique_customers desc;
-- 89. Which customers made purchases above the average sale amount?
select c.customer_id,
    c.first_name,
    c.last_name,
    sum(s.total_amount) as total_spent
from sales s
    inner join customers c on c.customer_id = s.customer_id
group by c.customer_id,
    c.first_name,
    c.last_name
having sum(s.total_amount) > (
        select avg(total_amount)
        from sales
    )
order by total_spent desc;
with avg_sales as (
    select avg(total_amount) as avg_amount
    from sales
),
customer_totals as (
    select c.customer_id,
        c.first_name,
        c.last_name,
        sum(s.total_amount) as total_spent
    from sales s
        inner join customers c on c.customer_id = s.customer_id
    group by c.customer_id,
        c.first_name,
        c.last_name
)
select ct.customer_id,
    ct.first_name,
    ct.last_name,
    ct.total_spent
from customer_totals ct
    cross join avg_sales a
where ct.total_spent > a.avg_amount
order by ct.total_spent desc;
-- 90. Which customers purchased more products than the average quantity purchased per customer?
select c.customer_id,
    c.first_name,
    c.last_name,
    sum(s.quantity_sold) as total_quantity_purchased
from sales s
    inner join customers c on c.customer_id = s.customer_id
group by c.customer_id,
    c.first_name,
    c.last_name
having sum(s.quantity_sold) > (
        select avg(customer_total)
        from (
                select sum(quantity_sold) as customer_total
                from sales
                group by customer_id
            ) as avg_per_customer
    )
order by total_quantity_purchased desc;
with customer_quantities as (
    select customer_id,
        sum(quantity_sold) as total_quantity
    from sales
    group by customer_id
),
avg_quantity as (
    select avg(total_quantity) as avg_total
    from customer_quantities
)
select c.customer_id,
    c.first_name,
    c.last_name,
    cq.total_quantity as total_quantity_purchased
from customers c
    inner join customer_quantities cq on c.customer_id = cq.customer_id
    cross join avg_quantity a
where cq.total_quantity > a.avg_total
order by total_quantity_purchased desc;
-- ADVANCED WINDOW + ANALYTICAL PROBLEMS
-- 91. Which customers rank in the top 10% of spending?
-- 1. calculate customerspending(querry 1)
-- 2. Select total and id from customerspending. Do the Percent_Rank on the total as Ranked(Querry 2)
-- 3. Combine both customer spending and ranked using a join with the id's from both querries. Then do the filter r.pct_rank <= 0.10
WITH customerspending AS (
    SELECT c.customer_id,
        c.first_name,
        c.last_name,
        SUM(s.total_amount) AS total_spent
    FROM customers c
        JOIN sales s ON c.customer_id = s.customer_id
    GROUP BY c.customer_id,
        c.first_name,
        c.last_name
),
ranked AS (
    SELECT customer_id,
        total_spent,
        PERCENT_RANK() OVER (
            ORDER BY total_spent DESC
        ) AS pct_rank
    FROM customerspending
)
SELECT r.customer_id,
    c.first_name,
    c.last_name,
    r.total_spent
FROM ranked r
    JOIN customers c ON r.customer_id = c.customer_id
WHERE r.pct_rank <= 0.10
ORDER BY r.total_spent DESC;
-- 92. Which products contribute to the top 50% of total revenue?
select p.product_name,
    sum(s.total_amount) as total_revenue
from sales s
    join products p on s.product_id = p.product_id
group by p.product_name
order by total_revenue desc
limit (
        select (count(*) * 0.5)
        from products
    );
-- half of the sales
-- 93. Which customers made purchases in consecutive months?
with monthly_purchases as (
    select distinct s.customer_id,
        date_trunc('month', s.sale_date) as month
    from sales s
),
ranked_months as (
    select customer_id,
        month,
        lag(month) over (
            partition by customer_id
            order by month
        ) as prev_month
    from monthly_purchases
)
select distinct customer_id
from ranked_months
where prev_month = month - interval '1 month';
-- 94. Which products experienced the largest difference between stock quantity and total quantity sold?
select p.product_id,
    p.product_name,
    p.stock_quantity,
    coalesce(sum(s.quantity_sold), 0) as total_sold,
    (
        p.stock_quantity - coalesce(sum(s.quantity_sold), 0)
    ) as difference
from products p
    left join sales s on p.product_id = s.product_id
group by p.product_id,
    p.product_name,
    p.stock_quantity
order by difference desc;
-- 95. Which customers have spending above the average spending of their membership tier?
WITH CustomerSpending AS (
    SELECT c.customer_id,
        c.membership_status,
        SUM(s.total_amount) AS total_spent
    FROM customers c
        JOIN sales s ON c.customer_id = s.customer_id
    GROUP BY c.customer_id,
        c.membership_status
),
TierAverage AS (
    SELECT membership_status,
        AVG(total_spent) AS avg_spent
    FROM CustomerSpending
    GROUP BY membership_status
)
SELECT cs.customer_id,
    cs.membership_status,
    cs.total_spent,
    ta.avg_spent
FROM CustomerSpending cs
    JOIN TierAverage ta ON cs.membership_status = ta.membership_status
WHERE cs.total_spent > ta.avg_spent;
-- 96. Which products have higher sales than the average sales within their category?
with productsales as (
    select p.product_id,
        p.product_name,
        p.category,
        sum(s.total_amount) as total_sales
    from products p
        join sales s on p.product_id = s.product_id
    group by p.product_id,
        p.product_name,
        p.category
),
categoryavg as (
    select category,
        avg(total_sales) as avg_sales
    from productsales
    group by category
)
select ps.product_id,
    ps.product_name,
    ps.category,
    ca.avg_sales,
    ps.total_sales
from productsales ps
    join categoryavg ca on ps.category = ca.category
where ps.total_sales > ca.avg_sales;
-- 97. Which customer made the largest single purchase relative to their total spending?
select c.customer_id,
    c.first_name,
    c.last_name,
    max(s.total_amount) as largest_single_purchase,
    sum(s.total_amount) as total_spending,
    round(
        max(s.total_amount) / sum(s.total_amount) * 100,
        2
    ) as percentage_of_total
from sales s
    inner join customers c on c.customer_id = s.customer_id
group by c.customer_id,
    c.first_name,
    c.last_name
order by percentage_of_total desc
limit 1;
-- 98. Which products rank among the top 3 most sold products within each category?
select product_name,
    category,
    total_quantity_sold,
    category_rank
from (
        select p.product_id,
            p.product_name,
            p.category,
            sum(s.quantity_sold) as total_quantity_sold,
            dense_rank() over (
                partition by p.category
                order by sum(s.quantity_sold) desc
            ) as category_rank
        from sales s
            inner join products p on s.product_id = p.product_id
        group by p.product_id,
            p.product_name,
            p.category
    ) as ranked_products
where category_rank <= 3
order by category,
    category_rank;
-- 99. Which customers are tied for the highest total spending?
select c.customer_id,
    c.first_name,
    c.last_name,
    sum(s.total_amount) as total_spending
from sales s
    inner join customers c on c.customer_id = s.customer_id
group by c.customer_id,
    c.first_name,
    c.last_name
having sum(s.total_amount) = (
        select max(total_spending)
        from (
                select sum(s.total_amount) as total_spending
                from sales s
                    inner join customers c on c.customer_id = s.customer_id
                group by c.customer_id
            ) as max_spending
    )
order by total_spending desc;
-- 100. Which products generated sales every year present in the dataset?
select p.product_id,
    p.product_name,
    p.category
from products p
where not exists (
        select distinct extract(
                year
                from s.sale_date
            ) as sale_year
        from sales s
        where s.product_id = p.product_id
        except
        select distinct extract(
                year
                from s2.sale_date
            ) as dataset_year
        from sales s2
    )
order by p.product_name;
-- 101. Update the products table to assign a price_category as Expensive (price > 1000), Moderate (price between 500 and 1000), or Affordable (price < 500) using CASE WHEN
alter table products
add column price_category text;
--> Add column
update products --> Update table column
set price_category = case
        when price > 1000 then 'Expensive'
        when price between 500 and 1000 then 'Moderate'
        when price < 500 then 'Affordable'
        else null
    end;
-- 102. Update the customers table to assign a customer_level based on total spending as VIP (>20000), Regular (10000–20000), or New (<10000) using CASE WHEN
alter table customers
add column customer_total_spending decimal(10, 2),
    add column customer_level text;
select *
from customers;
update customers
set customer_total_spending = coalesce(s.total_spent, 0),
    customer_level = case
        when coalesce(s.total_spent, 0) > 20000 then 'VIP'
        when coalesce(s.total_spent, 0) between 10000 and 20000 then 'Regular'
        when coalesce(s.total_spent, 0) < 10000 then 'New'
        else 'New'
    end
from (
        select customer_id,
            sum(total_amount) as total_spent
        from sales
        group by customer_id
    ) s
where customers.customer_id = s.customer_id;
-- 103. Update the products table to assign a stock_status as Low Stock or Sufficient Stock based on stock_quantity using CASE WHEN
-- Step 1: Add the stock_status column
alter table products
add column stock_status text;
-- Step 2: Update with CASE WHEN based on stock_quantity
update products
set stock_status = case
        when stock_quantity < 50 then 'Low Stock'
        when stock_quantity >= 50 then 'Sufficient Stock'
        else null
    end;
select *
from products p;
-- 104. Display each customer’s registration year from the registration_date
select customer_id,
    first_name,
    last_name,
    registration_date,
    extract(
        year
        from registration_date
    ) as registration_year
from customers
order by registration_year desc,
    first_name;
-- 105. Count how many customers registered in each year
select extract(
        year
        from registration_date
    ) as registration_year,
    count(*) as customers_registered
from customers
group by extract(
        year
        from registration_date
    )
order by registration_year desc;
-- 106. Find the total sales amount for each month
select extract(
        year
        from sale_date
    ) as year,
    extract(
        month
        from sale_date
    ) as month,
    sum(total_amount) as total_sales
from sales
group by extract(
        year
        from sale_date
    ),
    extract(
        month
        from sale_date
    )
order by year desc,
    month desc;
-- 107. Show all sales made in the year 2023
select s.sale_id,
    c.first_name,
    c.last_name,
    p.product_name,
    s.sale_date,
    s.quantity_sold,
    s.total_amount
from sales s
    inner join customers c on c.customer_id = s.customer_id
    inner join products p on p.product_id = s.product_id
where extract(
        year
        from s.sale_date
    ) = 2023
order by s.sale_date desc;
-- 108. Find the total sales amount for each year
select extract(
        year
        from sale_date
    ) as year,
    sum(total_amount) as total_sales
from sales
group by extract(
        year
        from sale_date
    )
order by year desc;
-- 109. Calculate the number of days each customer has been registered (from registration_date to current date)
select customer_id,
    first_name,
    last_name,
    registration_date,
    current_date - registration_date as days_registered
from customers
order by days_registered desc;
-- 110. Display each sale and extract the year and month from the sale date
select sale_id,
    sale_date,
    extract(
        year
        from sale_date
    ) as sale_year,
    extract(
        month
        from sale_date
    ) as sale_month
from sales
order by sale_date desc;
-- 111. Display each customer’s email and replace null values with 'No Email Provided' using COALESCE
select customer_id,
    first_name,
    last_name,
    coalesce(email, 'No Email Provided') as email
from customers
order by first_name;
-- 112. Find customers who do not have an email address
select customer_id,
    first_name,
    last_name,
    email
from customers
where email is null
order by first_name;
-- 113. Find products that have never been sold using a subquery
select product_id,
    product_name,
    category,
    price
from products
where product_id not in (
        select distinct product_id
        from sales
    )
order by product_name;
-- 114. Find customers who have not made any purchases using a subquery
select customer_id,
    first_name,
    last_name,
    email
from customers
where customer_id not in (
        select distinct customer_id
        from sales
    )
order by first_name;
-- 115. Update the products table to assign a price_category (Premium, Standard, Budget) based on price using CASE WHEN
-- Update with CASE WHEN based on price
update products
set price_category = case
        when price > 1000 then 'Premium'
        when price between 500 and 1000 then 'Standard'
        when price < 500 then 'Budget'
        else null
    end;
select *
from products p;
-- 116. Create a PostgreSQL function/procedure that takes a minimum revenue as input and returns all products whose total sales exceed that value
create or replace function get_products_by_min_revenue(min_revenue numeric) returns table(
        product_id int,
        product_name varchar,
        total_amount numeric
    ) as $$ -- define the columns being returned
    begin return query
select p.product_id,
    p.product_name,
    sum(s.quantity_sold * p.price) as total_amount
from products p
    inner join sales s on p.product_id = s.product_id
group by p.product_id,
    p.product_name
having sum(s.quantity_sold * p.price) > min_revenue;
--> min revenue is the variable that will be passed to the fxn
end;
$$ language plpgsql;
select *
from get_products_by_min_revenue(400);
-- Returns all products with total sales > 400
-- 117. Create a PostgreSQL function/procedure that takes a customer_id as input and returns the total amount spent by that customer
create or replace function calculate_total_spent(customer_id_arg int) returns numeric as $$
declare total numeric := 0;
-- declare empty variable
begin
select coalesce(sum(total_amount), 0) -- return value or 0 if no sale else set sales amount
    into total
from sales
where customer_id = customer_id_arg;
-- this is where the id is appssed to the sales table
raise notice 'total amount spent by customer %: %',
customer_id_arg,
total;
-- like print statement in python
return total;
exception
when others then raise exception 'error calculating total for customer %: %',
customer_id_arg,
sqlerrm;
end;
$$ language plpgsql;
SELECT calculate_total_spent(16);
--> customer_id number 2  
-- 118. Create a PostgreSQL function/procedure that takes a start_date and end_date as input and returns the number of orders made within that date range
create or replace function count_orders_in_date_range(start_date date, end_date date) returns integer language plpgsql as $$
declare order_count integer;
begin
select count(*) into order_count
from sales
where sale_date >= start_date
    and sale_date <= end_date;
return order_count;
end;
$$;
select count_orders_in_date_range('2023-12-07', '2024-07-08');
--> This uses a select function to trigger the fxn
-- 119. Create a PostgreSQL stored procedure that inserts a new record into the sales table 
create or replace procedure insert_sale(
        p_sale_id int,
        p_customer_id int,
        p_product_id int,
        p_quantity_sold int,
        p_sale_date date,
        p_total_amount decimal
    ) language plpgsql as $$ begin
insert into sales (
        sale_id,
        customer_id,
        product_id,
        quantity_sold,
        sale_date,
        total_amount
    )
values (
        p_sale_id,
        p_customer_id,
        p_product_id,
        p_quantity_sold,
        p_sale_date,
        p_total_amount
    );
end;
$$;
call insert_sale(16, 16, 15, 4, '2024-07-08', 799.96);
-->'Call' --> Triggers the stored procedure
select *
from sales s;
-- 120. Create an index on the product_id column in the sales table to improve join performance
create index idx_sales_product_id on sales(product_id);
-- 121. Create an index on the registration_date column in the customers table to improve filtering by date
create index idx_customers_registration_date on customers (registration_date);
-- 122. Write a transaction that inserts a new sale using sale_id, customer_id, product_id, quantity_sold, sale_date, and total_amount, then updates the corresponding product stock_quantity, ensuring both operations succeed or fail together
begin;
insert into sales (
        sale_id,
        customer_id,
        product_id,
        quantity_sold,
        sale_date,
        total_amount
    )
values (101, 201, 301, 5, '2026-04-23', 500.00);
update products
set stock_quantity = stock_quantity - 5
where product_id = 301;
commit;
--> sample
-- 123. Write a transaction that updates a customer’s email and rolls back the change if the email is invalid
-- 124. Create a view that shows total revenue per product
create or replace view product_revenues as
select p.product_name,
    p.category,
    coalesce(sum(s.total_amount), 0) as product_revenue
from products p
    left join sales s on p.product_id = s.product_id
group by p.product_name,
    p.category
order by product_revenue desc;
select *
from product_revenues;
-- 125. Create a view that shows each customer and their total spending
create or replace view customer_spending as
select c.first_name,
    c.last_name,
    coalesce(sum(s.total_amount), 0) as total_spending
from customers c
    left join sales s on s.customer_id = c.customer_id
group by c.first_name,
    c.last_name
order by total_spending desc;
select *
from customer_spending;
-- 126. Use UNION to combine a list of all customer first names and product names into a single column -- Use UNION to remove duplicates.
-- Use UNION ALL if duplicates are acceptable (faster).
-- Both columns must have compatible data types.
select first_name as name
from customers
union
select product_name as name
from products
order by name;
-- 127. Use INTERSECT to find values that appear in both a list of customer IDs and a list of customer IDs who made purchases
select customer_id
from customers
intersect
select customer_id
from sales;
-- 128. Perform an anti-join to find products that have never been sold using LEFT JOIN
select p.product_id,
    p.product_name
from products p
    left join sales s on p.product_id = s.product_id
where s.product_id is null;
-- 129. Use NOT EXISTS to find customers who have not made any purchases
--> NOT EXISTS → TRUE → customer is included in the result.
--> SELECT 1 is a placeholder — only the existence of rows matters
select c.customer_id,
    c.first_name,
    c.last_name
from customers c
where not exists (
        select 1
        from sales s
        where s.customer_id = c.customer_id
    );
-- 130. Cast the price column to an integer and display it alongside the original price
--> price::INTEGER AS price_int is similar to cast(price as integer) as price_int
select price,
    cast(price as integer) as price_int
from products;
-- 131. Convert registration_date to text format and display it in 'YYYY-MM' format
select to_char(registration_date, 'yyyy-mm') as registration_month
from customers;
-- 132. The following query returns an error due to improper GROUP BY usage. Identify and fix the issue
-- SELECT product_id, product_name, SUM(total_amount) FROM sales GROUP BY product_id;
select product_id,
    sum(total_amount)
from sales
group by product_id;
-- 133. The following query incorrectly filters aggregated results using WHERE. Identify and correct it
-- SELECT product_id, SUM(total_amount) FROM sales WHERE SUM(total_amount) > 1000 GROUP BY product_id;
select product_id,
    sum(total_amount)
from sales
group by product_id
having sum(total_amount) > 1000;
-- 134. The following query returns incorrect results because it uses the wrong join condition. Identify and fix it
-- SELECT *
-- FROM assignment.sales s
-- JOIN assignment.products p
--   ON s.customer_id = p.product_id;
select *
from sales s
    join products p on s.product_id = p.product_id;
-- error was here<<
-- 135. Replace NULL email values with 'No Email Provided' using COALESCE if any
select customer_id,
    coalesce(email, 'no email provided') as email
from customers;
-- 136. Trim any leading or trailing spaces from customer first names if any
select trim(first_name) as first_name
from customers;
-- 137. Convert all customer emails to lowercase if any
update customers
set email = lower(email);
-- 138. Replace empty strings in phone numbers with NULL if any
UPDATE customers
SET phone_number = NULLIF(phone_number, '');
-- 139. Extract the year from registration_date and handle any NULL dates gracefully if any
select customer_id,
    coalesce(
        extract(
            year
            from registration_date
        ),
        0
    ) as registration_year
from customers;