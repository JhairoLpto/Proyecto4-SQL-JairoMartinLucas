-- (Hecho con la base de datos demo-20250901-3m.sql.gz, la más pequeña)
-- 1 --
select flight_id from flights where status = 'On Time';

-- 2 -- (He puesto 900.000 porque no hay resultados con 1.000.000)
select * from bookings where total_amount > 900000;

-- 3 -- (aircraft_data = airplane_data, en mi bbdd se llama así)
select * from airplanes_data;

-- 4 -- (En mi base de datos airplane_code no está en flights pero este sería la consulta que habría que hacer)
select airplane_code from flights where model like '%Boeing 737%';

-- 5 --
select * from tickets where passenger_name like 'Irina%';

-- 6 --
select city from airports_data group by city having count(*) >= 2;

-- 7 -- (Esta tampoco puedo saber el resultado porque flights no tiene airplane_code)
select airplane_code, count(*) from flights group by airplane_code

-- 8 --
select book_ref, count(ticket_no) from tickets group by book_ref having count(ticket_no) > 1;

-- 9 --
select * from flights where actual_departure > scheduled_departure + interval '1 hour';
