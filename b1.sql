-- lỗi ở WHERE status = 'COMPLETED' AND SUM(total_price) > 0
-- viết lại

select city, sum(total_price) as revenue
from Bookings
where status = 'COMPLETED'
group by city
having sum(total_price) > 0;