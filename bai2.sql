CREATE TABLE customer (
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(15)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customer(customer_id),
    total_amount DECIMAL(10,2),
    order_date DATE
);

create view v_order_summary as
select c.full_name,o.total_amount,o.order_date
from customer c join orders o on c.customer_id = o.customer_id;

select * from v_order_summary;

create view v_order as
select * from orders where total_amount >= 1000000

update v_order
set total_amount = 1 
where order_id = 1;

create view v_monthly_sales as
select 
    DATE_TRUNC('month', order_date) as month,
    sum(total_amount) as total_revenue
from orders
group by DATE_TRUNC('month', order_date)
order by month;

drop view v_monthly_sales;

/*
	DROP VIEW:
		Dùng để xóa View thông thường (virtual view)
		View chỉ là câu truy vấn lưu sẵn → không lưu dữ liệu thật
		Xóa nhanh, không ảnh hưởng dữ liệu gốc
	DROP MATERIALIZED VIEW:
		Dùng để xóa Materialized View
		Materialized View có lưu dữ liệu vật lý
		Xóa sẽ giải phóng cả dữ liệu đã lưu
*/