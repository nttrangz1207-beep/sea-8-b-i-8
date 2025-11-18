-- giảng viên có tổng doanh thu q1/2023>1,000,000
create database calog_db;
use calog_db;
SELECT g.ten_giang_vien,
       SUM(d.gia_tien) AS tong_doanh_thu_q1
FROM ghi_danh d
JOIN khoa_hoc k ON d.id_khoa_hoc = k.id_khoa_hoc
JOIN giang_vien g ON k.id_giang_vien = g.id_giang_vien
WHERE d.ngay_ghi_danh BETWEEN '2023-01-01' AND '2023-03-31'
GROUP BY g.ten_giang_vien
HAVING SUM(d.gia_tien) > 1000000;
-- khoá học phổ biến nhưng tỷ lệ hoàn thanhf <50%(ít nhất 2 học viên ghi danh) 
SELECT k.ten_khoa_hoc,
       COUNT(*) AS so_luong_ghi_danh,
       ROUND(100.0 * SUM(CASE WHEN d.trang_thai_hoan_thanh = 'Da hoan thanh' THEN 1 ELSE 0 END) / COUNT(*), 2) AS ty_le_hoan_thanh
FROM ghi_danh d
JOIN khoa_hoc k ON d.id_khoa_hoc = k.id_khoa_hoc
GROUP BY k.id_khoa_hoc, k.ten_khoa_hoc
HAVING COUNT(*) >= 2
   AND (SUM(CASE WHEN d.trang_thai_hoan_thanh = 'Da hoan thanh' THEN 1 ELSE 0 END) * 1.0 / COUNT(*)) < 0.5;
-- học viên tích cực nhất đã ghi danh >= 2 khoá học khác nhau và tổng chi tiêu > 1,000,000 
SELECT d.id_hoc_vien,
       COUNT(DISTINCT d.id_khoa_hoc) AS so_khoa_hoc_da_dang_ky,
       SUM(d.gia_tien) AS tong_chi_tieu
FROM ghi_danh d
GROUP BY d.id_hoc_vien
HAVING COUNT(DISTINCT d.id_khoa_hoc) >= 2
   AND SUM(d.gia_tien) > 1000000;
-- doanh thu theo tháng trong năm 2023 
SELECT MONTH(d.ngay_ghi_danh) AS thang_ghi_danh,
       SUM(d.gia_tien) AS tong_doanh_thu
FROM ghi_danh d
WHERE YEAR(d.ngay_ghi_danh) = 2023
GROUP BY MONTH(d.ngay_ghi_danh)
HAVING SUM(d.gia_tien) > 1000000
ORDER BY thang_ghi_danh ASC;

