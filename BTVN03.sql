/* Thiết kế I/O và luồng:
- Dữ liệu đầu vào: min_trust_score
- Logic kiểm tra: 
	IF min_trust_score < 0
		TB lỗi: 'Giá trị điểm tín nhiệm không hợp lệ'
		Dừng luồng
	ELSE IF min_trust_score không phải số
		TB lỗi: định dạng dữ liệu
	ELSE
		Gán giá trị vào câu lệnh truy vấn
*/

-- Thực thi: 
CREATE DATABASE bai3;
USE bai3;

CREATE TABLE Drivers (
	driver_id INT PRIMARY KEY AUTO_INCREMENT,
    driver_name VARCHAR(50) NOT NULL,
    status VARCHAR(10) NOT NULL,
    trust_score DECIMAL(2,1) NOT NULL CHECK(trust_score > 0), -- Check điểm tín nhiệm không âm
    distance_km DECIMAL(10,2) NOT NULL CHECK(distance_km > 0)
);

SELECT driver_id, driver_name, status, trust_score, distance_km
FROM Drivers
WHERE status = 'AVAILABLE' AND trust_score >= 4
ORDER BY 
	distance_km ASC, -- Khoảng cách gần nhất
    trust_score DESC; -- Điểm tín nhiệm cao nhất