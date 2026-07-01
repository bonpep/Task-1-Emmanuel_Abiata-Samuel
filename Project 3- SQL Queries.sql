show databases;
create database DecodeLab_project3;
use DecodeLab_project3;
select * from orders;
select * from orders;
use decodelab_project3;
select count(*)as total_rows
from orders;
select * from orders;
select count(*) as total_rows
from orders;

# 1. Previewing the dataset

select *
from orders
limit 10;

# 2. Overall business summary
select
count(orderid) as Total_Orders,
round(sum(totalprice), 2) as Total_Revenue,
round(avg(totalprice), 2) as Average_Order_Value
from orders;

# 3. Product performance
Select Product,
count(orderid) as Number_Of_Orders,
round(sum(TotalPrice), 2) as Total_Revenue,
round(avg(totalprice), 2) as Average_Order_Value
From orders
group by Product
order by Total_Revenue desc;

# 4. Payment method
select PaymentMethod,
count(orderid) as Number_Of_Orders,
round(sum(totalprice), 2) as Total_Revenue
from orders
group by paymentmethod
order by Total_Revenue desc;

# 5. Referral source
select ReferralSource,
count(OrderId) as Number_Of_Orders,
round(sum(Totalprice), 2) as Total_Revenue
from orders
Group by ReferralSource
order by Total_Revenue desc;

# 6. Order status
select OrderStatus,
count(OrderId) as Number_Of_Orders,
round(sum(TotalPrice), 2) as Total_Revenue
from orders
group by OrderStatus
order by Total_Revenue desc;

# High value orders
select
OrderID,
Product,
Quantity,
UnitPrice,
TotalPrice
from orders
where TotalPrice >= 3000
order by TotalPrice desc;

# Low-Value Order
select 
OrderID,
Product,
Quantity,
UnitPrice,
TotalPrice
from orders
where TotalPrice < 30
order by TotalPrice asc;

# Coupon performance
Select
CouponCode,
count(OrderID) as Number_of_orders,
round(sum(TotalPrice), 2) as Total_revenue,
round(avg(TotalPrice), 2) as Average_order_value
from orders
group by CouponCode
order by Total_revenue;

# Products that generated high revenue
select
Product,
round(sum(TotalPrice), 2) as Total_revenue
from orders
group by Product
having sum(TotalPrice) > 180000
order by Total_revenue desc;