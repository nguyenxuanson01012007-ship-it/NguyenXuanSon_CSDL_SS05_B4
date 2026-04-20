-- Cách 1: dùng OR 
-- Ưu điểm: phù hợp khi muốn kết hợp lọc nhiều cột khác nhau
-- Nhược điểm: Biến câu SQL thành "bức tường chữ" nếu chỉ lọc trên 1 cột. Khó bảo trì
SELECT * FROM Orders 
WHERE status = 'KHACH_HUY' 
   OR status = 'QUAN_DONG_CUA' 
   OR status = 'KHONG_CO_TAI_XE' 
   OR status = 'BOM_HANG';
   
-- Cách 2: dùng IN
SELECT * FROM Orders 
WHERE status IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');
-- Ưu điểm: Là tiêu chuẩn vàng để lọc nhiều giá trị trên cùng một cột tốc độ xử lý của Database thường nhanh hơn
-- Nhược điểm: Nếu Backend gửi xuống một mảng rỗng khiến câu lệnh thành IN (), SQL sẽ báo lỗi cú pháp ngay lập tức.

-- => Nên dùng phương pháp IN
