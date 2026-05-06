-- Hướng tiếp cận 1 (Lọc Trễ - Bad Practice):
-- Hướng tiếp cận 2 (Lọc Sớm - Clean Code)
-- so sánh hiệu năng của 2 cách
-- cách 1 group by phải lọc hết tất cả dữ liệu dù không cần thiết. do đó tốn nhiều hiệu năng hơn
-- dùng nhiều RAM và CPU hơn để nhóm và tính toán
-- cách 2 vì đã dùng where để lọc những dữ liệu không cần thiết ngay từ đầu, nên sẽ tiết kiệm hơn, hiệu năng tốt, nhanh hơn cách 1
-- ít dòng, ít tính toán nên RAM và CPU giảm, nhanh rõ hơn 

-- thực thi
select hotel_id
from Bookings
where status = 'COMPLETED'
group by hotel_id
having COUNT(*) >= 50
    and avg(total_price) > 3000000;