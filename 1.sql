-- Nghĩa là chỉ cần tìm thấy 1 dòng phù hợp trong Payments
-- thì hệ thống dừng kiểm tra ngay lập tức
-- Điều này giúp tối ưu hiệu năng khi dữ liệu rất lớn
-- Ngoài ra NOT IN còn dễ gặp lỗi logic nếu subquery chứa NULL.

select s.email
from students s
where not exists (
    select 1
    from payments p
    where p.student_id = s.id
    and year(p.payment_date) = 2024
);