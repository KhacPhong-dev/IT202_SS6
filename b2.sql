-- lỗi ở group by hotel_id
-- sửa lại
select hotel_id, min(price_per_night) as min_price
from Rooms
group by hotel_id;