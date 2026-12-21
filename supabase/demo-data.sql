-- MiKaja · datos demostrativos para dos bodegas
-- PREPARACIÓN:
-- 1) Crear manualmente en Supabase Auth estos usuarios:
--    demo.lospinos@mikaja-demo.com
--    demo.sanmartin@mikaja-demo.com
-- 2) Ejecutar este archivo completo en SQL Editor.
-- 3) Este script crea las bodegas, perfiles y datos operativos de muestra.
-- Re-ejecutable: actualiza los datos de estas dos bodegas de demostración.

do $$
declare
  u1 uuid;
  u2 uuid;
  b1 uuid;
  b2 uuid;
begin
  select id into u1 from auth.users where lower(email)=lower('demo.lospinos@mikaja-demo.com') limit 1;
  select id into u2 from auth.users where lower(email)=lower('demo.sanmartin@mikaja-demo.com') limit 1;

  if u1 is null or u2 is null then
    raise exception 'Primero crea en Authentication > Users las cuentas demo.lospinos@mikaja-demo.com y demo.sanmartin@mikaja-demo.com.';
  end if;

  select business_id into b1 from public.profiles where user_id=u1;
  if b1 is null then
    insert into public.businesses(name) values ('Bodega Los Pinos · Demo') returning id into b1;
    insert into public.profiles(user_id,business_id,role) values (u1,b1,'admin');
  else
    update public.businesses set name='Bodega Los Pinos · Demo' where id=b1;
  end if;

  select business_id into b2 from public.profiles where user_id=u2;
  if b2 is null then
    insert into public.businesses(name) values ('Bodega San Martín · Demo') returning id into b2;
    insert into public.profiles(user_id,business_id,role) values (u2,b2,'admin');
  else
    update public.businesses set name='Bodega San Martín · Demo' where id=b2;
  end if;

  insert into public.business_data(business_id,products,cash,updated_at)
  values (
    b1,
    '[
      {"id":101,"name":"Arroz extra 1 kg","category":"Abarrotes","qty":42,"min":12,"cost":3.2,"price":4.2},
      {"id":102,"name":"Azúcar rubia 1 kg","category":"Abarrotes","qty":28,"min":10,"cost":3.1,"price":4},
      {"id":103,"name":"Aceite vegetal 1 L","category":"Abarrotes","qty":16,"min":8,"cost":7.1,"price":8.5},
      {"id":104,"name":"Leche evaporada","category":"Lácteos","qty":35,"min":12,"cost":3.4,"price":4.5},
      {"id":105,"name":"Fideos 500 g","category":"Abarrotes","qty":9,"min":10,"cost":2.1,"price":3}
    ]'::jsonb,
    jsonb_build_array(
      jsonb_build_object('id',1001,'type','income','date',to_char(current_date,'YYYY-MM-DD'),'desc','Venta del día','category','Ventas','amount',186.50),
      jsonb_build_object('id',1002,'type','expense','date',to_char(current_date,'YYYY-MM-DD'),'desc','Pago de electricidad','category','Servicios','amount',42.00),
      jsonb_build_object('id',1003,'type','expense','date',to_char(current_date-1,'YYYY-MM-DD'),'desc','Compra: Arroz extra 1 kg','category','Compras','amount',64.00,'purchase',true,'productId',101,'productName','Arroz extra 1 kg','qty',20,'unitCost',3.2,'store','Distribuidora Lima'),
      jsonb_build_object('id',1004,'type','income','date',to_char(current_date-1,'YYYY-MM-DD'),'desc','Venta: Leche evaporada','category','Ventas','amount',45.00,'productId',104,'productName','Leche evaporada','qty',10,'unitPrice',4.5),
      jsonb_build_object('id',1005,'type','income','date',to_char(current_date-2,'YYYY-MM-DD'),'desc','Venta: Arroz extra 1 kg','category','Ventas','amount',42.00,'productId',101,'productName','Arroz extra 1 kg','qty',10,'unitPrice',4.2),
      jsonb_build_object('id',1006,'type','income','date',to_char(current_date-3,'YYYY-MM-DD'),'desc','Venta: Azúcar rubia 1 kg','category','Ventas','amount',32.00,'productId',102,'productName','Azúcar rubia 1 kg','qty',8,'unitPrice',4),
      jsonb_build_object('id',1007,'type','income','date',to_char(current_date-4,'YYYY-MM-DD'),'desc','Venta: Aceite vegetal 1 L','category','Ventas','amount',51.00,'productId',103,'productName','Aceite vegetal 1 L','qty',6,'unitPrice',8.5),
      jsonb_build_object('id',1008,'type','expense','date',to_char(current_date-5,'YYYY-MM-DD'),'desc','Compra de bolsas','category','Otros','amount',18.00)
    ) || (
      select jsonb_agg(jsonb_build_object(
        'id',11000 + d*10 + v.product_id,'type','income','date',to_char(current_date-d,'YYYY-MM-DD'),
        'desc','Venta: '||v.product_name,'category','Ventas',
        'amount',(1 + ((d + v.product_id) % 3))*v.unit_price,
        'productId',v.product_id,'productName',v.product_name,
        'qty',1 + ((d + v.product_id) % 3),'unitPrice',v.unit_price
      ))
      from generate_series(1,14) d
      cross join (values
        (101,'Arroz extra 1 kg',4.2::numeric),
        (102,'Azúcar rubia 1 kg',4.0::numeric),
        (103,'Aceite vegetal 1 L',8.5::numeric),
        (104,'Leche evaporada',4.5::numeric),
        (105,'Fideos 500 g',3.0::numeric)
      ) as v(product_id,product_name,unit_price)
    ),
    now()
  )
  on conflict (business_id) do update
    set products=excluded.products,cash=excluded.cash,updated_at=now();

  insert into public.business_data(business_id,products,cash,updated_at)
  values (
    b2,
    '[
      {"id":201,"name":"Arroz corriente 1 kg","category":"Abarrotes","qty":55,"min":15,"cost":2.8,"price":3.8},
      {"id":202,"name":"Azúcar blanca 1 kg","category":"Abarrotes","qty":19,"min":10,"cost":3.3,"price":4.2},
      {"id":203,"name":"Gaseosa 1.5 L","category":"Bebidas","qty":7,"min":8,"cost":5.2,"price":6.5},
      {"id":204,"name":"Atún en lata","category":"Enlatados","qty":24,"min":8,"cost":4.1,"price":5.5},
      {"id":205,"name":"Detergente en bolsa","category":"Limpieza","qty":13,"min":6,"cost":4.8,"price":6}
    ]'::jsonb,
    jsonb_build_array(
      jsonb_build_object('id',2001,'type','income','date',to_char(current_date,'YYYY-MM-DD'),'desc','Ventas de la mañana','category','Ventas','amount',243.00),
      jsonb_build_object('id',2002,'type','expense','date',to_char(current_date,'YYYY-MM-DD'),'desc','Movilidad y reparto','category','Transporte','amount',16.00),
      jsonb_build_object('id',2003,'type','expense','date',to_char(current_date-1,'YYYY-MM-DD'),'desc','Compra: Atún en lata','category','Compras','amount',82.00,'purchase',true,'productId',204,'productName','Atún en lata','qty',20,'unitCost',4.1,'store','Mayorista Central'),
      jsonb_build_object('id',2004,'type','income','date',to_char(current_date-1,'YYYY-MM-DD'),'desc','Venta: Arroz corriente 1 kg','category','Ventas','amount',57.00,'productId',201,'productName','Arroz corriente 1 kg','qty',15,'unitPrice',3.8),
      jsonb_build_object('id',2005,'type','income','date',to_char(current_date-2,'YYYY-MM-DD'),'desc','Venta: Gaseosa 1.5 L','category','Ventas','amount',52.00,'productId',203,'productName','Gaseosa 1.5 L','qty',8,'unitPrice',6.5),
      jsonb_build_object('id',2006,'type','income','date',to_char(current_date-3,'YYYY-MM-DD'),'desc','Venta: Atún en lata','category','Ventas','amount',55.00,'productId',204,'productName','Atún en lata','qty',10,'unitPrice',5.5),
      jsonb_build_object('id',2007,'type','expense','date',to_char(current_date-4,'YYYY-MM-DD'),'desc','Pago de agua','category','Servicios','amount',28.00),
      jsonb_build_object('id',2008,'type','income','date',to_char(current_date-5,'YYYY-MM-DD'),'desc','Venta variada','category','Ventas','amount',134.00)
    ) || (
      select jsonb_agg(jsonb_build_object(
        'id',21000 + d*10 + v.product_id,'type','income','date',to_char(current_date-d,'YYYY-MM-DD'),
        'desc','Venta: '||v.product_name,'category','Ventas',
        'amount',(1 + ((d + v.product_id) % 3))*v.unit_price,
        'productId',v.product_id,'productName',v.product_name,
        'qty',1 + ((d + v.product_id) % 3),'unitPrice',v.unit_price
      ))
      from generate_series(1,14) d
      cross join (values
        (201,'Arroz corriente 1 kg',3.8::numeric),
        (202,'Azúcar blanca 1 kg',4.2::numeric),
        (203,'Gaseosa 1.5 L',6.5::numeric),
        (204,'Atún en lata',5.5::numeric),
        (205,'Detergente en bolsa',6.0::numeric)
      ) as v(product_id,product_name,unit_price)
    ),
    now()
  )
  on conflict (business_id) do update
    set products=excluded.products,cash=excluded.cash,updated_at=now();
end $$;
