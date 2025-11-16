Insert into customer ( strore_id, first_name, last_name, email, address_id)
values ('2','ANNA','HILL','ANNA.HILL@sakilacustomer.org','5');

UPDATE customer
SET email = REPLACE(email, '@sakilacustomer.org', '@sakilacustomer.com')
WHERE first_name = 'JENNIFER';

UPDATE customer
SET active = 0
WHERE customer_id = 25;

/*
Giảm rủi ro mất dữ liệu quan trọng
Xóa vĩnh viễn (DELETE) khiến dữ liệu biến mất hoàn toàn. Nếu cần tra cứu lịch sử giao dịch, đối soát thanh toán, hay khôi phục nhầm, thì dữ liệu đã mất không thể lấy lại.
Xóa mềm (đánh dấu inactive) cho phép giữ toàn bộ lịch sử.

Hỗ trợ phân tích dữ liệu & hành vi khách hàng
Dữ liệu khách hàng từng hoạt động vẫn rất cần cho báo cáo: tần suất mua, hành vi rời bỏ (churn analysis), giá trị vòng đời khách hàng (Customer Lifetime Value).
Nếu DELETE mất dữ liệu → doanh nghiệp không thể phân tích chính xác.

Đảm bảo toàn vẹn dữ liệu (Referential Integrity)
Các bảng khác như payment, rental… đang khóa ngoại tới customer.
Nếu DELETE, có nguy cơ lỗi toàn vẹn hoặc phải xóa theo dây chuyền.
Xóa mềm giúp dữ liệu liên quan vẫn an toàn.
*/

