CREATE DATABASE SESSION05_BAI03;
USE SESSION05_BAI03;

CREATE TABLE Drivers (
    driver_id INT PRIMARY KEY,
    driver_name VARCHAR(100) NOT NULL,
    status VARCHAR(20) NOT NULL,
    trust_score INT NOT NULL,
    distance_km DECIMAL(4,2) NOT NULL
);

INSERT INTO Drivers (driver_id, driver_name, status, trust_score, distance_km)
VALUES
	(1, 'Nguyễn Văn A', 'AVAILABLE', 95, 1.2),
	(2, 'Trần Thị B', 'AVAILABLE', 88, 1.5),
	(3, 'Lê Văn C', 'AVAILABLE', 80, 1.5),
	(4, 'Phạm Thị D', 'AVAILABLE', 92, 2.0),
	(5, 'Hoàng Văn E', 'BUSY', 85, 1.0),
	(6, 'Ngô Thị F', 'AVAILABLE', 70, 0.8),
	(7, 'Đỗ Văn G', 'LOCKED', 90, 1.3),
	(8, 'Phan Thị H', 'AVAILABLE', 85, 3.0),
	(9, 'Vũ Văn I', 'AVAILABLE', 99, 1.2),
	(10, 'Đặng Thị K', 'AVAILABLE', 82, 2.5);

SELECT * FROM Drivers
WHERE status = 'AVAILABLE' AND trust_score > 80
ORDER BY distance_km, trust_score DESC ;
