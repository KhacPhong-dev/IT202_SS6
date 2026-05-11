select user_id,count(*) as total_booking,
sum(
	case
	when status = 'CANCELLED' then 1
	else 0
	end
    ) as total_cancelled
from Bookings
group by user_id
having count(*) >= 10 and 
sum(
	case
	when status = 'CANCELLED' then 1
	else 0
	end
)> 5;