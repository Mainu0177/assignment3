
-- Query 1
select b.booking_id,
    u.name as customer_name,
    v.name as vehicle_name,
    b.start_date,
    b.end_date,
    b.booking_status from bookings b inner join users u on b.user_id = u.user_id inner join vehicles v on b.vehicle_id = v.vehicle_id;


-- Query 2
select v.vehicle_id,
    v.name,
    v.type,
    v.model,
    v.registration_number,
    v.rental_price,
    v.availability_status as status from vehicles v where not exists(select 1 from bookings b where b.vehicle_id = v.vehicle_id);


-- Query 3
select vehicle_id,
    name,
    type,
    model,
    registration_number,
    rental_price,
    availability_status as status from vehicles where type = 'car' and availability_status = 'available';

-- Query 4
select v.name as vehicle_name, count(b.booking_id) as total_bookings
from vehicles v inner join bookings b on v.vehicle_id = b.vehicle_id group by v.vehicle_id, v.name having count(b.booking_id) > 2;
