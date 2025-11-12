create table ss8_kha1.order_detail (
    id serial primary key ,
    order_id int,
    product_name varchar(200),
    quantity int,
    unit_price numeric
);

create or replace procedure calculate_order_total(
    order_id_input INT,
    OUT total NUMERIC
) language plpgsql
as $$
    begin
        SELECT SUM(unit_price * quantity)
        INTO total
        FROM ss8_kha1.order_detail
        WHERE order_id = order_id_input;
    end;
$$;

CALL calculate_order_total(1, NULL);