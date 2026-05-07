-- Ý tưởng logic & Thiết kế

-- Nhóm theo user_id
-- Đếm tổng số lần đặt (bất kể trạng thái): COUNT(*)
-- Đếm số đơn bị hủy: Dùng CASE WHEN bên trong hàm tổng hợp để chỉ đếm khi status = 'CANCELLED'
-- Cách hay nhất: SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END)
-- Hoặc ngắn hơn: COUNT(CASE WHEN status = 'CANCELLED' THEN 1 END)


-- Sau đó dùng HAVING để lọc những user thỏa mãn cả 2 điều kiện cùng lúc.\
SELECT 
    user_id,
    COUNT(*) AS total_bookings,
    COUNT(CASE WHEN status = 'CANCELLED' THEN 1 END) AS cancelled_bookings
FROM bookings
GROUP BY user_id
HAVING total_bookings >= 10 
   AND cancelled_bookings > 5;