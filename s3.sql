CREATE DATABASE IF NOT EXISTS MarketingCampaign;
USE MarketingCampaign;

CREATE TABLE Students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    amount DECIMAL(15, 2),
    payment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(id)
);

INSERT INTO Students (name, email) VALUES
('Nguyen Van A', 'vana@gmail.com'),
('Tran Thi B', 'thib@gmail.com'),
('Le Van C', 'vanc@gmail.com'),
('Pham Minh D', 'minhd@gmail.com');

INSERT INTO Payments (student_id, amount, payment_date) VALUES
(1, 500000, '2023-12-20'), 
(1, 300000, '2024-01-15'), 
(2, 1000000, '2023-11-10'), 
(3, 200000, '2025-01-01');

-- Với một hệ thống 5 triệu người dùng, hiệu năng không còn là sở thích mà là sự sống còn. Đây là lý do Dev B (dùng NOT EXISTS) giành chiến thắng:
-- Cơ chế "Short-circuit" (Dừng sớm)
-- Cách hoạt động: Khi bạn dùng EXISTS hoặc NOT EXISTS, SQL Engine không quan tâm truy vấn con trả về bao nhiêu dòng hay dữ liệu gì. Nó chỉ đi tìm sự tồn tại.
-- Hiệu quả: Ngay khi quét bảng Payments và tìm thấy dòng đầu tiên khớp với student_id đang xét, nó lập tức dừng lại và trả về kết quả (TRUE). Nó không cần quét hết phần còn lại của bảng Payments cho học viên đó nữa.
-- So với NOT IN: NOT IN thường phải thực hiện quét và thu thập toàn bộ danh sách kết quả của Subquery vào bộ nhớ trước khi đối soát. Nếu Subquery trả về 1 triệu ID, mỗi dòng ở bảng ngoài phải "so găng" với danh sách 1 triệu ID đó. 
-- Ngoài ra, NOT IN sẽ trả về kết quả rỗng (không xác định) nếu trong danh sách Subquery có bất kỳ giá trị NULL nào, điều này cực kỳ nguy hiểm về mặt logic.