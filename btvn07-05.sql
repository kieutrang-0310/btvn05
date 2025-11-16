select customer_id, amount , payment_date
from sakila.payment
where payment_date >'2005-08-01' and amount>9.00
order by amount DESC;
 
 select payment_id, customer_id, staff_id, amount
 from sakila.payment
 where amount=0.00 or (staff_id='1' and amount>10.00)
 order by customer_id DESC;
 
 /* 
 phân tích cvà nhận định 
 1:Khách hàng vip
 - kết quả từ nhiệm vụ một cho thấy các giao dịch giá trị cáo ( amount>9.00) thường đến từ nhóm khách hàng chi nhiều tiền
 - việc sắp xếp kết quả theo amount giảm dần giúp ta có thể nhìn nhận nhanh chóng những khach shnagf có mức chi tiêu cao , xác định được những khách hnagf vip nhanh hơn, từ đó có thể hỗ trợ xác định nhóm khách hàng này
 -các thông tin này giúp cho cửa hàng tập trung vào việc chăm sóc , ưu đãi , xây dựng các chương trình để có thể giữ chân các khách hàng thân thiết
 2:Giao dịch bất ngờ
 - các giao dịch có số tiền bằng 0.00 có thể là dấu hiệu:
 + khachs hàng áp dụng các chương trình khuyến mại có giá trị cao , bốc thăm được quà tặng , những phiếu giảm giá
 + các giao dịch này có thể là ở việc nhân viên có sai sót trong viêcj tính bill , áp dụng sai mã hoặc các chương trình khuyến mại
 + giao dịch bằng 0.00 có thể ở việc hế thống lỗi , không kịp cập nhật giá tiền , các sản phẩm khách hàng mua
 - những vấn đề này quản lý cần quan tâm  kỹ:
 + đế tránh việc làm giảm doanh thu , doanh số bán hàng
 + để có thể sửa chữa kịp thời những sai sót , kịp thời xin lỗi tới khách hàng bị ảnh hưởng bới những sai sót không đáng có này
 + kịp thời tranning lại , sửa chữa những lỗi sai của nhân viên để tránh những sai sót lần sau
 3.Hiệu suất nhân viên
- kết quả từ nhiệm vụ 2 cho thấy nhân viên staff_id=1 có khả năng xử lý các giá trị giao dịch rất cao . Đây là một dấu hiệu tốt cho thấy cách làm việc của nhân viên này rất hiệu quả , cách làm việc năng suất . Tuy nhiên chỉ dựa vào vào kết quả đó không thể đáng giá toàn bộ được việc nhân viên đó có tích cực hay ko
- để đánh giá toàn thể nhân viên này thì cần dựa vào việc:
+ doanh thu cá nhân hàng tháng mà nhân viên này đem lại
+ so sánh tổng số giờ làm việc , sóo ngày làm việc của nhân viên
+ xem tỷ lệ giao dịch của nhân viên này với các khách hàng
