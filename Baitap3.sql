/*
Trong hệ thống có 5 triệu users, NOT EXISTS tối ưu hơn NOT IN nhờ cơ chế:
Short-circuit (Dừng sớm)
Khi Database kiểm tra một học viên, EXISTS chỉ cần tìm thấy:
1 dòng thanh toán đầu tiên
thì sẽ kết luận ngay:
EXISTS = TRUE
và dừng truy vấn con ngay lập tức.
Điều này giúp:
giảm số dòng phải quét
giảm CPU và I/O
tận dụng Index hiệu quả hơn
Đặc biệt với bảng Payments cực lớn, cơ chế dừng sớm giúp hiệu năng vượt trội hơn NOT IN, vì NOT IN thường phải xử lý toàn bộ tập dữ liệu trước khi so sánh.
Ngoài ra, NOT EXISTS còn an toàn hơn khi dữ liệu có NULL.
Vì vậy trong hệ thống production lớn, NOT EXISTS là lựa chọn tối ưu hơn về Performance.
*/

SELECT s.email
FROM Students s
WHERE NOT EXISTS (
    SELECT 1
    FROM Payments p
    WHERE p.student_id = s.student_id
      AND YEAR(p.payment_date) = 2024
);