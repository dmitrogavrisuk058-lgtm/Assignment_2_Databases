explain analyze
select name, surname, address, product_name, order_date
from opt_clients as cl
left join public.opt_orders ord on cl.id = ord.client_id
    and status = 'active'
    /*where status = 'active'*/
left join public.opt_products prod on ord.product_id = prod.product_id
where prod.product_category = 'Category5' and ord.product_id > 920 and ord.product_id < 940 and order_date > '2022-01-01' and order_date < '2024-05-28'
group by name, surname, address, product_name, order_date
