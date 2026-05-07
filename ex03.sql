/* 1. THIẾT KẾ I/O & LUỒNG (Ý TƯỞNG LOGIC):
   - Đầu vào (Input): Bảng quản lý đơn đặt phòng (giả sử tên là Bookings) chứa thông tin user_id và status.
   - Đầu ra (Output): Danh sách user_id thỏa mãn đồng thời 2 điều kiện về tổng đơn và số đơn hủy.
   
   - Giải quyết bẫy dữ liệu: Để đếm riêng số đơn 'CANCELLED' trong cùng một dòng SELECT với tổng đơn, 
     em sẽ sử dụng kỹ thuật "Conditional Aggregation" (Tổng hợp có điều kiện).
   - Cơ chế: 
     + Sử dụng SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END). 
     + Logic: Nếu dòng đó là 'CANCELLED', nó trả về 1, ngược lại trả về 0. Hàm SUM sẽ cộng dồn các số 1 này lại, 
       kết quả chính là số lượng đơn bị hủy của user đó.
     + Cách này tối ưu hơn việc viết nhiều câu truy vấn con (subquery) lồng nhau.

   2. TRIỂN KHAI SQL:
*/

SELECT 
    user_id,
    -- Đếm tổng tất cả các đơn đặt phòng của user
    COUNT(*) AS total_bookings,
    -- Chỉ đếm những đơn có trạng thái là 'CANCELLED'
    SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) AS cancelled_bookings
FROM 
    Bookings
GROUP BY 
    user_id
-- Lọc kết quả sau khi đã gom nhóm bằng HAVING
HAVING 
    total_bookings >= 10 
    AND cancelled_bookings > 5;