-- Trong SQL, NOT IN hoạt động tương đương với:
-- SQLNOT (room_id = val1 OR room_id = val2 OR room_id = val3 ...)
-- Khi subquery trả về NULL (dù chỉ 1 dòng), thì sẽ xuất hiện phép so sánh:
-- room_id = NULL → kết quả là UNKNOWN (không phải TRUE, cũng không phải FALSE).
-- → Toàn bộ biểu thức NOT ( ... OR UNKNOWN ...) sẽ trở thành UNKNOWN.
-- → Không dòng nào thỏa mãn, query trả về 0 kết quả dù thực tế có rất nhiều phòng chết.
-- Đây là một trong những bug kinh điển và nguy hiểm nhất của SQL.

-- Cách tốt nhất & tối ưu nhất: Dùng LEFT JOIN + IS NULL
-- Lý do:

-- Rõ ràng, dễ đọc
-- Database tối ưu tốt (thường dùng Hash Anti Join hoặc Nested Loop)
-- Không bị ảnh hưởng bởi NULL
-- Hiệu năng cao hơn NOT IN và NOT EXISTS trong hầu hết trường hợp trên bảng lớn.

-- Cách thay thế cũng an toàn:

-- NOT EXISTS (rất tốt)
-- NOT IN + lọc WHERE room_id IS NOT NULL trong subquery

SELECT 
    r.room_id,
    r.room_name,
    r.hotel_id,
    r.price_per_night,
    r.room_type,
    r.status AS room_status
FROM rooms r
LEFT JOIN bookings b ON r.room_id = b.room_id
WHERE b.room_id IS NULL
ORDER BY r.hotel_id, r.room_id;