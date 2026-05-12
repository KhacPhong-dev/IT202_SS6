select r.room_id, r.room_name
from Rooms r
left join Bookings b
on r.room_id = b.room_id
where b.room_id is null;
