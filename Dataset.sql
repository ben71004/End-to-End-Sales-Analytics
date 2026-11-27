use DataSet;

--Top 10 profitable products
select top 10 product_name, sum(profit) as total_profit
from DatasetTable
group by product_name
order by total_profit desc;


--Top 10 customers by sales
select top 10 customer_name, sum(sales) as total_sales
from DataSetTable where customer_name is not null
group by customer_name
order by total_sales desc;


--Region-wise total sales
select region, sum(sales) as total_sales 
from DatasetTable 
group by region;


--Category-wise average profit
select category, avg(profit) as average_profit 
from DatasetTable 
group by category;


--Highest discount category
select top 1 category, avg(discount) as highest_avg_disc 
from DatasetTable 
group by category 
order by highest_avg_disc desc;


--Orders with negative profit
select order_id, product_name, sales, profit 
from DatasetTable 
where profit<0 
order by profit;


--Monthly sales trend
select year(order_date) as year, month(order_date) as month, sum(sales) as total_sales 
from DatasetTable 
group by year(order_date), month(order_date) 
order by year, month;


--Market-wise revenue analysis
select market, sum(sales) as revenue, sum(profit) as total_profit, count(distinct(order_id)) as orders, (100 * (sum(sales)/sum(sum(sales)) over())) as revenue_share_pct 
from DatasetTable 
group by market 
order by revenue desc;

--Top-performing sub-categories
select top 5 sub_category, sum(sales) as total_sales, sum(profit) as total_profit 
from DatasetTable 
group by sub_category 
order by total_profit desc;


--Ship mode usage analysis
select ship_mode, count(*) as times_used, round(avg(shipping_cost),2) as avg_shipping_cost 
from DatasetTable 
group by ship_mode 
order by times_used desc;
