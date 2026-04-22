SELECT SUM(total_spent)
FROM (
SELECT student_id, SUM(amount) as total_spent
FROM Payments
GROUP BY student_id
HAVING SUM(amount) > 10000000
) AS student;

-- FROM chưa có bí danh nên MySQL kh biết để xử lý cần thêm tên vào cuối FROM để chạy 