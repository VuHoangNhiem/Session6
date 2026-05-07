SELECT 
    hotel_id,
    COUNT(*) AS total_completed,
    AVG(total_price) AS avg_revenue
FROM bookings
GROUP BY hotel_id
HAVING COUNT(CASE WHEN status = 'COMPLETED' THEN 1 END) >= 50
   AND AVG(CASE WHEN status = 'COMPLETED' THEN total_price END) > 3000000;
   -- Gom tất cả đơn (cả hủy, pending, failed…) rồi mới lọc bằng HAVING.
   
   SELECT 
    hotel_id,
    COUNT(*) AS total_completed,
    AVG(total_price) AS avg_revenue
FROM bookings
WHERE status = 'COMPLETED'                    -- Lọc sớm ngay từ đầu
GROUP BY hotel_id
HAVING COUNT(*) >= 50 
   AND AVG(total_price) > 3000000;

-- Tiêu chí || Cách 1 (Lọc Trễ) || Cách 2 (Lọc Sớm) || Người thắng
-- Hiệu năng (Performance)|| Kém || Tốt || Cách 2
-- Số lượng row xử lý || Toàn bộ bảng (hàng triệu row) || Chỉ row COMPLETED || Cách 2
-- RAM & CPU || Cao (phải group by tất cả trước) || Thấp || Cách 2
-- Index utilization || Khó tối ưu || "Dễ dùng index trên (status, hotel_id)" || Cách 2
-- Độ rõ ràng code || Khó hiểu || "Rõ ràng, dễ bảo trì" || Cách 2