create database Project; 
use project;
select * from project.books;
select * from project.customers;
select * from project.orders; 

-- 1-all the book in "Fiction"

select * from project.books where `Genre` = "Fiction";

-- 2)-find books published after the year- 1950

select * from project.books where `Published_Year` > 1950;

-- 3)- list all customer from the canda

select * from project.customers where `Country` = "Canada";

-- 4)-show the orders placed to November 2023

select * from project.orders where `Order_Date` between '2023-11-01' and '2023-11-30';

-- 5)-Retrieve the total stock of books avaible
select sum(`Stock`) as total_stock from project.books;

-- 6)- Find the details of the most expensive book

select * from project.books order by `Price` desc limit 1;

-- 7)- show all customer who ordered more then 1 quantity of a book

select * from project.orders where `Quantity` > 1 ;

-- 8)- Retrieve all order where the total amount exceeds $20;

select * from project.orders
where `Total_Amount` > 20;

-- 9)- List all genres avaibale in the books table -> distinct used of remove dulpicate value
select distinct `Genre` from project.books;

-- 10):- Find the books with the lowest stock

select * from project.books order by `Stock` asc limit 1;

-- 11):- Calculate the total revenue generated from all orders;
select sum(`Total_Amount`)as Total_Amount from project.orders;

-- 12)- Retrieve the total number of books sold for each genre;
select distinct orders.`quantity`,books.`Genre`,sum(orders.`Quantity`) 
from orders inner join books
on orders.`Book_ID` = books.`Book_ID`
group by orders.`Quantity`,books.`Genre`;

-- 13)-Find the average price of books in the "Fantasy" genre;
select `Genre`,avg(`Price`) from project.books
group by `Genre`
having `Genre` = "Fantasy";

-- 14):- List Customers who have placed at least 2 orders;
select customers.`Customer_ID`,customers.`Name`,count(orders.`Order_ID`) from project.customers join project.orders
on customers.`Customer_ID` = orders.`Customer_ID`
group by customers.`Customer_ID`,customers.`Name`
having count(orders.`Order_ID`) > 2;

-- 15)-Find the most frequently ordered book
SELECT 
    books.`Book_ID`,
    books.`Title`,
    COUNT(`Order_ID`) AS order_number
FROM
    orders
        JOIN
    books ON books.`Book_ID` = orders.`Book_ID`
GROUP BY books.`Book_ID`,books.`Title`
ORDER BY order_number DESC
LIMIT 1;

-- 16)- show the top 3 most expensive books of 'Fantasy' Genre;
select * from books
where `Genre` = "Fantasy"
order by `Price` desc limit 3;

-- 17)-Retrive the total quantity of books sold by each author;

select books.`Author`,sum(orders.`Quantity`)from books join
orders on books.`Book_ID` = orders.`Book_ID`
group by books.`Author`;

-- 18)- list the cities where customers who spent over $30 are located

select distinct customers.`city`,orders.`Total_Amount` from orders join customers
on orders.`Customer_ID` = customers.`Customer_ID`
where orders.`Total_Amount` > 30;

-- 19)- Find the customer who spent the most on orders:

select customers.`Customer_ID`,customers.`Name`,sum(orders.`Total_Amount`) as Total_Sum
from customers join orders
on customers.`Customer_ID` = orders.`Customer_ID` 
group by customers.`Name`,customers.`Customer_ID`
order by Total_Sum desc limit 1;

-- 20)- calculate the stock remaining after fulfilling all orders;

select books.`Book_ID`,books.`Title`,books.`stock`,orders.`Quantity`,(books.`stock` - orders.`Quantity`) as Total_Stock from books
join orders on books.`Book_ID` = orders.`Book_ID`;
