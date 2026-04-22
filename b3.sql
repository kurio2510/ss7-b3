-- Bảo vệ quan điểm:
-- với NOT IN Database thường phải:
-- Tạo ra toàn bộ tập kết quả con
-- So sánh từng dòng của Students với toàn bộ tập đó
-- với NOT EXISTS Chạy theo kiểu:
-- Với mỗi student -> đi tìm trong Payments xem có bản ghi phù hợp không

-- Cơ chế “Short-circuit” (Dừng sớm)
-- khi dùng EXISTS Nếu tìm thấy 1 dòng sẽ DỪNG NGAY không scan tiếp nữa

-- B là người chiến thắng về mặt hiệu năng (Performance) vì:
-- trong 1 database có 5tr student và phải lọc ra những người đã mua từ năm 2024
-- NOT IN sẽ phải giữ/so sánh với những người 2024 không có “dừng sớm” theo từng dòng
-- NOT EXISTS nếu đã mua > tìm thấy 1 dòng > dừng ngay; nếu chưa mua > scan index

-- Thực thi:
SELECT Students.email
FROM Students
WHERE NOT EXISTS (
    SELECT 1
    FROM Payments
    WHERE Payments.student_id = Students.id
      AND YEAR(Payments.payment_date) = 2024
);