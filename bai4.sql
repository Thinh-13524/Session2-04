Phân tích vấn đề
Hiện trạng lỗi
Cột Phone đang dùng kiểu INT
INT không lưu số 0 ở đầu
Ví dụ: 0981234567 → 981234567
Hậu quả:
Sai dữ liệu số điện thoại
Khách hàng không đăng nhập được

Giải pháp 1: ALTER trực tiếp
Giải pháp 2: Tạo cột mới + migrate

Tiêu chí	              ALTER trực tiếp	Add + migrate
Độ an toàn	                 Thấp	           Cao
Downtime	                 Có thể có	       Gần như không
Kiểm soát dữ liệu	         Không	           Có
Phù hợp 2M records	        ️ Rủi ro	           Tốt
Độ phức tạp	                 Đơn giản	       Trung bình

Chốt giải pháp: Chọn Giải pháp 2

ALTER TABLE users ADD phone_new VARCHAR(15);
UPDATE users
SET phone_new = CAST(phone AS CHAR);
ALTER TABLE users DROP COLUMN phone;
ALTER TABLE users CHANGE phone_new phone VARCHAR(15);