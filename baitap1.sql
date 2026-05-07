-- Sai lầm nằm ở toán tử "="
-- "=" chỉ dùng khi Subquery trả về đúng 1 giá trị duy nhất

SELECT title, price
FROM Courses
WHERE price = (SELECT price FROM Courses WHERE instructor_id = 5);

-- Ban đầu instructor_id = 5 chỉ có 1 khóa học
-- Ví dụ Subquery trả về:
-- 500000

-- SQL sẽ hiểu là:
-- WHERE price = 500000
-- => Hợp lệ


-- Nhưng khi giảng viên có thêm nhiều khóa học
-- Subquery có thể trả về:
-- 500000
-- 700000
-- 900000

-- Lúc này SQL bị hiểu thành:
-- WHERE price = (500000, 700000, 900000)

-- "=" không thể so sánh 1 giá trị với nhiều giá trị
-- => MySQL báo lỗi:
-- "Subquery returns more than 1 row"

-- Cách vá lỗi:
-- Dùng IN thay cho "="
-- Vì IN được thiết kế để làm việc với tập nhiều giá trị

SELECT title, price
FROM Courses
WHERE price IN (SELECT price FROM Courses WHERE instructor_id = 5);

-- SQL sẽ hiểu là:
-- WHERE price IN (500000, 700000, 900000)

-- => Dù giảng viên có 1 hay 100 khóa học
-- câu lệnh vẫn chạy đúng