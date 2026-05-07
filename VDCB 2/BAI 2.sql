-- 🔎 1. Phân tích kiến trúc (vì sao bị ONLY_FULL_GROUP_BY)

-- Câu lệnh:

-- SELECT hotel_id, room_name, MIN(price_per_night)
-- FROM Rooms
-- GROUP BY hotel_id;

-- 👉 Vấn đề nằm ở room_name

-- Khi dùng GROUP BY hotel_id, SQL đang nói:
-- → “Hãy gom tất cả các phòng theo từng khách sạn”

-- Nhưng trong mỗi khách sạn có N phòng khác nhau ⇒ N room_name khác nhau.

-- 👉 Trong phép toán GROUP BY:
-- - Các cột trong SELECT chỉ được phép:
--   1. Nằm trong GROUP BY (hotel_id)  
--   2. Hoặc là hàm tổng hợp (MIN, MAX, COUNT, AVG…)  
--   3. Hoặc phải có quan hệ hàm phụ thuộc (functional dependency rõ ràng)

-- ❌ room_name không thỏa điều kiện nào:
-- - Không nằm trong GROUP BY
-- - Không được aggregate
-- - Không đảm bảo chỉ có 1 giá trị duy nhất trong mỗi nhóm

-- 👉 Vì vậy MySQL 8 (ONLY_FULL_GROUP_BY) sẽ báo lỗi để tránh dữ liệu “mơ hồ”.

-- Nói đơn giản:
-- MySQL không biết lấy room_name nào trong nhiều phòng của cùng 1 khách sạn → nên bắt lỗi.

-- ────────────────────────────────────────

-- 🛠 2. Câu truy vấn đúng (lấy phòng rẻ nhất mỗi khách sạn)

-- ✔ Cách chuẩn (dùng JOIN + MIN):

SELECT r.hotel_id, r.room_name, r.price_per_night
FROM Rooms r
JOIN (
    SELECT hotel_id, MIN(price_per_night) AS min_price
    FROM Rooms
    GROUP BY hotel_id
) m
ON r.hotel_id = m.hotel_id
AND r.price_per_night = m.min_price;

-- 🎯 Kết quả:
-- - Mỗi hotel chỉ lấy 1 phòng
-- - Là phòng có giá thấp nhất
-- - Hiển thị đúng “Giá chỉ từ: X VNĐ” như yêu cầu nghiệp vụ