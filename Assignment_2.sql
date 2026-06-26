explain analyze
select cl.name, cl.surname, cl.address, prod.product_name, ord.order_date
from opt_clients as cl
left join public.opt_orders ord on cl.id = ord.client_id

left join public.opt_products prod on ord.product_id = prod.product_id
where prod.product_category = 'Category5' OR prod.product_category = 'Category1' and ord.product_id > 920 and ord.product_id < 960 and order_date > '2021-01-01' and order_date < '2024-05-28'
and  cl.status = 'active'
group by cl.name, cl.surname, cl.address, prod.product_name, ord.order_date;






explain analyze
with my_cte as (
    select prod.product_name, ord.order_date, ord.client_id
    from opt_orders ord
    left join opt_products prod on ord.product_id = prod.product_id
    where prod.product_id > 920 and prod.product_id < 960 and prod.product_category = 'Category5' and order_date > '2021-01-01' and order_date < '2024-05-28'
    group by prod.product_name, ord.order_date, ord.client_id
)

select cl.name, cl.surname, cl.address, my_cte.product_name, my_cte.order_date
from opt_clients cl
left join my_cte on my_cte.client_id = cl.id and cl.status = 'active'
group by cl.name, cl.surname, cl.address, my_cte.product_name, my_cte.order_date;

