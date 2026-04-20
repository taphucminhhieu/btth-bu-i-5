create database btthss5;
use btthss5;

CREATE TABLE Orders (
    order_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NULL COMMENT 'Khóa ngoại liên kết bảng Users. Cho phép NULL đối với đơn ảo do hệ thống tự sinh.',
    total_amount DECIMAL(15, 2) NOT NULL COMMENT 'Tổng giá trị thanh toán của đơn hàng.',
    status VARCHAR(50) NOT NULL DEFAULT 'PENDING' COMMENT 'Trạng thái: PENDING, SUCCESS, CANCELLED, ...',
    note TEXT NULL COMMENT 'Ghi chú của khách hàng hoặc admin (VD: "giao gấp", "hàng dễ vỡ").',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT 'Thời gian tạo đơn',
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'Thời gian cập nhật cuối'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

select order_id , user_id , total_amount, note, case
when total_amount > 4000000 then 'Nguy hiểm'
	else 'Bình thường'
    end as Alert_level
from orders
where total_amount  between 2000000 and 5000000
and status <> 'CANCELLED'
-- % kiểm tra đầu  -- kiểm tra cuối %  
and (note like '%gấp%' or user_id is null)  
order by total_amount DESC
limit 30 
offset 40;

-- bẫy Dùng OR sẽ khiến chỉ cần một điều kiện đúng là dữ liệu vẫn được trả về nên các đơn CANCELLED hoặc >10 triệu vẫn lọt, vì vậy phải dùng AND để đảm bảo cả hai điều kiện đều thỏa mãn mới được chọn. 