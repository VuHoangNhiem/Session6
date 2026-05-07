
-- 1. PHÂN TÍCH LỖI (Execution Order)

-- Thứ tự thực thi SQL trong Database Engine:
-- FROM → WHERE → GROUP BY → HAVING → SELECT → ORDER BY
--
-- LỖI Ở ĐÂY:
-- WHERE được xử lý TRƯỚC khi GROUP BY xảy ra,
-- nên tại thời điểm WHERE chạy, cột SUM(total_price)
-- CHƯA TỒN TẠI (vì chưa được tổng hợp).
--
-- Vì vậy dòng:
-- WHERE status = 'COMPLETED' AND SUM(total_price) > 0
-- ❌ Sai vì:
-- - SUM(total_price) là hàm tổng hợp → không dùng trong WHERE
-- - Điều kiện aggregate phải đặt trong HAVING

-- 2. CÁCH VIẾT ĐÚNG (FIX)

-- Lọc bản ghi trước khi gom nhóm bằng WHERE
-- Lọc kết quả sau khi gom nhóm bằng HAVING

SELECT 
    city,
    SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;


-- 3. KẾT LUẬN NGẮN GỌN

-- WHERE: lọc dữ liệu trước khi tính toán nhóm
-- HAVING: lọc sau khi đã có kết quả GROUP BY
-- Aggregate functions (SUM, AVG, COUNT...) => chỉ dùng trong HAVING hoặc SELECT