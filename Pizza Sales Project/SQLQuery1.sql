use PizzaDB;

select sum(total_price) as Total_Revenue from pizza_sales_excel_file;

select sum(total_price)/count(distinct order_id) as avg_order_value from pizza_sales_excel_file;

select sum(quantity) as Total_Pizza_Sold from pizza_sales_excel_file;


select count(distinct (order_id)) as Total_Orders from pizza_sales_excel_file;


select cast(cast(sum(quantity) as decimal(10,2))/cast(count(distinct order_id) as decimal(10,2)) as decimal(10,2)) as Average_Pizzas_Per_order 
from pizza_sales_excel_file;

select DATENAME(DW,order_date) as order_day,count(Distinct order_id) as Total_orders from pizza_sales_excel_file 
group by DATENAME(DW,order_date);

select DATENAME(Month,order_date) as Month_Name,Count(Distinct order_id) as Total_Orders from pizza_sales_excel_file 
group by DATENAME(Month,order_date)
order by Total_Orders Desc;

select*from pizza_sales_excel_file;

select pizza_category,sum(total_price) as Total_Sales,sum(Total_Price)*100/(select sum(Total_Price) from pizza_sales_excel_file
where MONTH(order_date)=1) as PCT from pizza_sales_excel_file
where MONTH(order_date)=1
group by pizza_category;

select pizza_category,sum(total_price) as Total_Sales,sum(Total_Price)*100/(select sum(Total_Price) from pizza_sales_excel_file) 
as PCT from pizza_sales_excel_file
group by pizza_category;

select pizza_size,cast(sum(total_price) as decimal(10,2)) as Total_Sales ,cast(sum(total_price)*100/(select sum(total_price) from pizza_sales_excel_file) as decimal(10,2)) as PCT
from pizza_sales_excel_file
where datepart(quarter,order_date)=1
group by pizza_size
order by PCT desc;

select*from pizza_sales_excel_file;

select top 5 pizza_name,sum(Total_Price) as Total_Revenue from pizza_sales_excel_file
group by pizza_name
order by Total_Revenue desc;

select top 5 pizza_name,sum(total_price) as Total_Revenue from pizza_sales_excel_file
group by pizza_name
order by Total_Revenue asc;

select top 5 pizza_name,sum(quantity) as Total_Quantity from pizza_sales_excel_file
group by pizza_name
order by Total_Quantity desc;

select top 5 pizza_name,sum(quantity) as Total_Quantity from pizza_sales_excel_file
group by pizza_name
order by Total_Quantity asc;

select Top 5 pizza_name,count(distinct order_id) as Total_Orders from pizza_sales_excel_file
group by pizza_name
order by Total_Orders desc;

select Top 5 pizza_name,count(distinct order_id) as Total_Orders from pizza_sales_excel_file
group by pizza_name
order by Total_Orders asc;

